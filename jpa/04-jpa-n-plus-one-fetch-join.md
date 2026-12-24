# JPA N+1 문제와 해결, 컬렉션 페이징 (2026-12-24)

## 1. N+1 문제

목록을 1번 조회한 뒤, 연관 엔티티 조회가 N번 더 나가는 문제.

```
memoRepository.findAll()          → select from memo             (1번)
  메모1 → getCategory().getName() → select from category id=1    (+1)
  메모2 → getCategory().getName() → select from category id=2    (+1)
```

- 원인: 첫 쿼리가 연관 테이블을 JOIN하지 않음 → 접근할 때마다 지연 로딩
- 내 코드에서 발생한 위치: `MemoResponse.from()`의 `memo.getCategory().getName()`
  → DTO 변환 안에 숨어 있어 서비스 코드만 보면 쿼리 한 번처럼 보임
- 같은 카테고리는 1차 캐시에서 꺼냄 → N은 메모 수가 아니라 **서로 다른 카테고리 수**

### 쿼리 수 세기

```yaml
spring.jpa.properties.hibernate.generate_statistics: true
```

로그의 `preparing N JDBC statements`에서 N이 실행된 SQL 수.

### 재현 (카테고리 10개, 메모 30개)

| 설정 | 쿼리 수 | 카테고리 조회 시점 |
|---|---|---|
| LAZY | 11 | `getName()`을 호출할 때 |
| EAGER | 11 | 메모 목록 조회 직후 |

- EAGER는 해결책이 아님: JPQL은 적힌 대로 memo만 조회한 뒤 카테고리를 하나씩 다시 조회
- 원칙: **연관관계는 전부 LAZY, 함께 필요한 곳에서만 한 번에 조회**

## 2. 해결 방법

### fetch join

```java
@Query("select m from Memo m left join fetch m.category")
List<Memo> findAllWithCategory();
```

| | `join` | `join fetch` |
|---|---|---|
| SELECT 대상 | memo만 | memo + category |
| `getCategory()` | 프록시 → N+1 그대로 | 진짜 객체 → 추가 쿼리 없음 |

- `join fetch`는 INNER JOIN → **카테고리가 없는 메모가 결과에서 빠짐**. 전부 필요하면 `left join fetch`

### @EntityGraph

```java
@EntityGraph(attributePaths = "category")
@Query("select m from Memo m")
List<Memo> findAllWithCategoryGraph();
```

- LEFT JOIN으로 함께 조회. 메서드 이름 쿼리에도 붙일 수 있음

### batch size

```yaml
spring.jpa.properties.hibernate.default_batch_fetch_size: 100
```

- 초기화되지 않은 여러 프록시를 `where id in (...)`으로 묶어 조회
- 쿼리 수: 1 + N → 1 + N/100 (올림)
- 한계
  - 연관관계가 여러 개면 연관관계마다 쿼리가 추가됨
  - 반복문에서 Repository를 직접 호출하는 것은 묶어 주지 않음
  - 보통 100~1000. Oracle은 IN 절 개수 제한 주의

### DTO 직접 조회

```java
@Query("""
        select new com.example.spring_lab.memo.dto.MemoResponse(m.id, m.content, c.name, m.createdAt)
        from Memo m left join m.category c
        """)
List<MemoResponse> findAllAsDto();
```

- 필요한 컬럼만 조회 → 프록시도 지연 로딩도 없음. `fetch` 없이 일반 join 사용

### 비교

| 방법 | 쿼리 수 (카테고리 10개) | 받는 것 |
|---|---|---|
| 그대로 | 11 | 엔티티 |
| fetch join | 1 | 엔티티 |
| @EntityGraph | 1 | 엔티티 |
| batch size 100 | 2 | 엔티티 |
| DTO 직접 조회 | 1 (이론값, 아직 안 해 봄) | DTO |

실무 조합: LAZY + batch size를 기본으로 켜고, 자주 호출되는 화면은 fetch join이나 DTO 조회

## 3. SQL로 작업하던 방식과 JPA

| 쿼리 종류 | 작업 방식 |
|---|---|
| 단순 조회 | 메서드 이름 쿼리 |
| 연관 엔티티 함께 조회 | SQL로 생각 → JPQL로 번역 → 로그로 확인 |
| 복잡한 통계 | DB 도구에서 SQL 작성·테스트 → 네이티브 쿼리에 붙여넣기 |

- 바인딩 값 로그: `logging.level.org.hibernate.orm.jdbc.bind: trace`

### 네이티브 쿼리 vs JPQL fetch join

- DB에서 실행되는 SQL과 속도는 거의 같음. 차이는 **결과 처리**
- 네이티브 쿼리로 `List<Memo>`를 받으면 JOIN을 해도 `memo.category`가 채워지지 않음 → N+1이 남음
  - 두 테이블에 같은 이름의 컬럼(`id`, `created_at`)이 있어 매핑 문제도 생길 수 있음

> 판단 기준: **엔티티로 받을 것인가, DTO로 받을 것인가**
> - 값을 바꾸거나 엔티티 로직이 필요하면 엔티티 → fetch join, @EntityGraph
> - 보여 주기만 하면 DTO → JPQL `select new`, 네이티브 쿼리

## 4. 컬렉션 fetch join + 페이징

```java
// 하면 안 되는 조합
@Query(value = "select m from Memo m join fetch m.comments",
       countQuery = "select count(m) from Memo m")
Page<Memo> findPageWithComments(Pageable pageable);
```

- 일대다를 JOIN하면 댓글 수만큼 행이 늘어남 → DB에서 "메모 10개"를 자를 수 없음
- Hibernate가 **전체를 가져와 메모리에서 페이징** → 데이터가 많으면 메모리 부족 위험
- 경고: `HHH90003004: firstResult/maxResults specified with collection fetch; applying in memory`

| 관계 | fetch join + 페이징 |
|---|---|
| `@ManyToOne`, `@OneToOne` | 괜찮음 (행이 늘지 않음) |
| `@OneToMany` 컬렉션 | 금지 → 컬렉션은 LAZY + batch size |

재발 방지: 경고 대신 예외가 나게 하는 설정

```yaml
spring.jpa.properties.hibernate.query.fail_on_pagination_over_collection_fetch: true
```

## 5. 이력서 소재로 쓰려면

- 전후 숫자 남기기: 쿼리 수, 응답 시간, 메모리 (데이터 1만 건 이상에서 측정)
- 순서: 문제 → 원인 → 개선 → 재발 방지
- 실습과 실무 경험은 구분해서 쓰기

## 6. 나중에 할 것

- [ ] `@DataJpaTest`로 Repository 테스트 작성
  - Spring Boot 4: `testImplementation("org.springframework.boot:spring-boot-starter-data-jpa-test")`
  - 조회 전에 `em.flush()` + `em.clear()` (1차 캐시 때문에 엉뚱하게 통과하는 것 방지)
- [ ] DTO 직접 조회로 쿼리 수 확인
- [ ] 메모 1만 건 + 댓글 5만 건으로 컬렉션 페이징 개선 전후 측정
