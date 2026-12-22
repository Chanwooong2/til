# JPA 영속성 전이, 페이징, 통계 쿼리, Auditing (2026-12-22)

## 1. 영속성 전이(cascade)와 고아 객체 제거(orphanRemoval)

| 옵션 | 하는 일 |
|---|---|
| `cascade = PERSIST` | 부모를 저장하면 자식도 저장 |
| `cascade = REMOVE` | 부모를 삭제하면 자식도 삭제 |
| `cascade = ALL` | 위 둘 포함 전부 |
| `orphanRemoval = true` | 부모의 컬렉션에서 빠진 자식을 DELETE |

- 쓰는 조건: **자식의 생명주기를 부모가 완전히 관리** + **다른 엔티티가 자식을 참조하지 않음**
- cascade와 연관관계의 주인은 별개
  - 주인 = 외래 키를 누가 관리하나
  - cascade = 저장·삭제를 같이 하나

### 실험: 메모(부모) - 댓글(자식)

```java
@Entity
public class Comment {
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "memo_id")
    private Memo memo;                       // 주인

    void assignMemo(Memo memo) { this.memo = memo; }   // 편의 메서드에서만 호출
}

// Memo
@OneToMany(mappedBy = "memo", cascade = CascadeType.ALL, orphanRemoval = true)
private List<Comment> comments = new ArrayList<>();

public void addComment(Comment comment) {
    comments.add(comment);
    comment.assignMemo(this);
}
public void removeComment(Comment comment) {
    comments.remove(comment);
}
```

| 단계 | 부모만 저장 (A) | 컬렉션에서 빼기 (B) | 부모 삭제 (C) |
|---|---|---|---|
| cascade 없음 | memo만 INSERT, **댓글은 조용히 저장 안 됨** | - | 댓글이 있으면 외래 키 제약 오류 |
| `ALL` | memo + comment INSERT | 리스트에서만 빠지고 **DB에 남음** | comment를 **하나씩** DELETE 후 memo DELETE |
| `ALL` + `orphanRemoval` | 동일 | 뺀 댓글 **DELETE** | 동일 |

- cascade 없이 저장하면 오류 없이 자식이 빠짐 → "저장했는데 왜 없지?"의 대표 원인
- `REMOVE`는 자식을 하나씩 조회해서 하나씩 DELETE → 자식이 많으면 쿼리도 많음

### orphanRemoval은 항상 같이 쓰나?

- 자식이 "부모의 일부"라면 `ALL + orphanRemoval`이 사실상 세트
- **켜면 안 되는 경우**
  - 자식이 다른 부모로 **이동**할 수 있을 때 → 빠지는 순간 DELETE
  - **소프트 삭제**(`deleted = true`) 정책일 때 → 이력·복구·감사
  - 연결만 끊고 자식은 따로 살아야 할 때 (태그 연결 해제 등)
- orphanRemoval은 사실상 부모 삭제도 전이 (부모가 지워지면 모든 자식이 고아)
- 컬렉션을 통째로 바꾸면 오류: `A collection with cascade="all-delete-orphan" was no longer referenced...`
  → 같은 리스트 안에서 `add`, `remove`, `clear`만 (setter를 열지 않는 이유)

| 관계 | cascade | orphanRemoval |
|---|---|---|
| 주문 → 주문 상품 | ALL | true |
| 게시글 → 첨부파일 | ALL | true |
| 장바구니 → 상품 (이동 가능) | PERSIST 정도 | false |
| 소프트 삭제 정책 | 상황에 따라 | false |
| 카테고리 → 메모 (독립적) | 없음 | false |

> 판단 질문: "부모와 연결이 끊긴 자식이 DB에 남아 있을 이유가 있는가?" 없으면 켜고, 있으면 끈다.

## 2. MyBatis → JPA 전환

| MyBatis | JPA |
|---|---|
| `selectById` | `findById` |
| `insert` | `save` |
| `update` 매퍼 | 조회 후 값 변경 (변경 감지) |
| `<resultMap>` + JOIN | 연관관계 매핑 + DTO 변환 |
| 단순 `where` | 메서드 이름 쿼리 |
| `<if>` 동적 조건 | JPQL null 처리, QueryDSL |
| `limit/offset` + count 쿼리 | **Pageable** |
| `group by` → resultType DTO | **JPQL DTO 조회** |
| DB 전용 함수, 복잡한 SQL | **네이티브 쿼리** |

### 실무에서는 섞어 쓴다

| 작업 | 많이 쓰는 방법 |
|---|---|
| 일반 CRUD | Spring Data JPA |
| 목록 + 페이징 | Pageable |
| 조건이 바뀌는 검색 | QueryDSL |
| 통계·리포트 | JPQL DTO 조회, 네이티브 쿼리, 또는 MyBatis |

- JPA와 MyBatis를 한 프로젝트에서 같이 쓰는 회사도 많음
- MyBatis 경력 = "JPA와 MyBatis를 언제 나눠 쓰는지 판단할 수 있다"는 강점

## 3. 페이징: Pageable

```java
// Repository
Page<Memo> findByCategoryId(Long categoryId, Pageable pageable);

// Service
public Page<MemoResponse> findPage(Long categoryId, Pageable pageable) {
    return memoRepository.findByCategoryId(categoryId, pageable).map(MemoResponse::from);
}

// Controller
@GetMapping("/categories/{id}/memos")
public Page<MemoResponse> page(
        @PathVariable("id") Long categoryId,
        @PageableDefault(size = 10, sort = "id", direction = Sort.Direction.DESC) Pageable pageable) { ... }
```

```http
GET http://localhost:8080/categories/1/memos?page=0&size=5&sort=id,desc
```

- SQL 로그: 목록 쿼리(`offset ... fetch first ...`) + **count 쿼리** 두 개
- 응답: `content` + `totalElements`, `totalPages` 등
- `page`는 **0부터**

### 패키지

```java
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.web.PageableDefault;
```

- **`java.awt.print.Pageable`(프린터용)과 헷갈리지 않기** → `org.springframework.data`로 시작하는지 확인
- `PageRequest.of(0, 10, Sort.by("id").descending())`: 코드에서 직접 만들 때
- `Slice`: 전체 개수 없이 다음 페이지 여부만 (count 생략, 무한 스크롤)

### Page를 그대로 반환하면 나오는 경고

```
Serializing PageImpl instances as-is is not supported...
```

- Spring Data 버전에 따라 JSON 모양이 바뀔 수 있다는 경고 (엔티티를 그대로 반환하지 말라는 것과 같은 이유)
- 해결
  - `@EnableSpringDataWebSupport(pageSerializationMode = VIA_DTO)` → `content` + `page`로 정리
  - 직접 `PageResponse<T>` record를 만들어 반환 (응답 형식을 화면과 약속할 때)

## 4. 통계 쿼리

### JPQL DTO 조회 (생성자로 받기)

```java
public record CategoryMemoCount(String categoryName, Long memoCount) {}

@Query("""
        select new com.example.spring_lab.memo.dto.CategoryMemoCount(c.name, count(m))
        from Memo m join m.category c
        group by c.name
        order by count(m) desc
        """)
List<CategoryMemoCount> countByCategory();
```

- `select new` + **패키지 전체 경로**
- 생성자 인자 순서·타입이 select 항목과 일치. `count()`는 **Long**
- `join m.category c`: ON 조건을 안 써도 매핑 정보로 생성
- 엔티티가 아니라 영속성 컨텍스트에 안 들어감 → 리포트·대시보드처럼 읽기 전용 통계에 적합

### 네이티브 쿼리 + 인터페이스 프로젝션 (getter로 받기)

```java
public interface DailyMemoCount {
    LocalDate getDay();
    Long getCnt();
}

@Query(value = """
        select cast(created_at as date) as day, count(*) as cnt
        from memo
        where created_at is not null
        group by 1
        order by 1
        """, nativeQuery = true)
List<DailyMemoCount> countByDay();
```

- `nativeQuery = true` → 실제 SQL (테이블·컬럼 이름)
- 컬럼 별칭(`day`, `cnt`)과 getter 이름(`getDay`, `getCnt`)이 맞으면 자동 연결
- DB 전용 함수 사용 가능. 대신 DB를 바꾸면 쿼리도 수정

## 5. GET vs POST, URL에 id를 넣어도 되나

| | GET (URL) | POST (본문) |
|---|---|---|
| 개발자 도구에서 보임 | 보임 | **보임** |
| HTTPS 전송 중 암호화 | 됨 | 됨 |
| 서버 접속 로그 | **남음** | 보통 안 남음 |
| 브라우저 기록·북마크 | **남음** | 안 남음 |

- POST로 보내도 숨겨지지 않음. GET의 실제 단점은 **기록에 남는다**는 것
- URL에 넣어도 됨: id, 페이지, 정렬, 일반 검색어
- URL에 넣으면 안 됨: 비밀번호, 토큰, 개인정보(주민번호·전화번호), 결제 정보
- **보안은 URL을 숨기는 게 아니라 서버의 권한 확인으로**
  - `/memos/102` → `/memos/103`으로 바꿔 남의 데이터를 보는 취약점 = **IDOR**
  - 서비스에서 소유자 확인 필수. 외부에 순번 id 노출이 싫으면 UUID (그래도 권한 확인은 필요)
- 실무 방식
  - REST: 조회 GET, 생성 POST, 수정 PUT/PATCH, 삭제 DELETE (GET은 캐시·멱등성)
  - SI·공공·일부 내부 시스템: 전부 POST (조직 표준인 경우가 많음)
  - 조회인데 POST가 합리적인 경우: 검색 조건에 개인정보, 조건이 너무 복잡하거나 길 때 → `POST /memos/search`
- 면접에서 "POST가 더 안전하다"는 답은 오히려 감점

## 6. BaseEntity + JPA Auditing

```java
@MappedSuperclass
@EntityListeners(AuditingEntityListener.class)
public abstract class BaseEntity {
    @CreatedDate
    @Column(updatable = false)
    private LocalDateTime createdAt;

    @LastModifiedDate
    private LocalDateTime updatedAt;
}

@EnableJpaAuditing          // 메인 클래스. 없으면 null로 남음
@SpringBootApplication
public class SpringLabApplication { ... }

@Entity
public class Memo extends BaseEntity { ... }
```

| 코드 | 의미 |
|---|---|
| `@MappedSuperclass` | 테이블이 아니라 상속받는 엔티티에 필드만 물려주는 부모 |
| `@EntityListeners(AuditingEntityListener.class)` | 저장·수정 시점을 감지해 값을 채우는 리스너 |
| `@CreatedDate` | 처음 저장 시각 |
| `@LastModifiedDate` | 저장·수정할 때마다 갱신 |
| `@Column(updatable = false)` | 생성 시각이 UPDATE 때 바뀌지 않게 |
| `abstract` | 혼자서는 객체로 못 만들게 |

- 패키지: `@CreatedDate`, `@LastModifiedDate`는 **`org.springframework.data.annotation`** (Spring Data 기능)
  - `@Id`는 `jakarta.persistence`였던 것과 반대 → 어느 층의 기능인지로 고르기
- 확인 결과: 생성 시 두 값이 같음, 변경 감지로 수정하면 `updated_at`만 바뀜, UPDATE SQL에 `updated_at` 포함
- 서비스 코드에 시각을 넣는 코드가 없어도 리스너가 채움 (MyBatis에서 매번 `now()` 넣던 것)
- `@CreatedBy`, `@LastModifiedBy`도 같은 방식 (로그인 사용자 정보 설정 필요 → 나중에)

## 7. 트러블슈팅

### 실험 API 호출 시 400

```http
POST http://localhost:8080/experiments/dirty/502
Content-Type: application/json

{
  "content": "OMGGGG",
}
```

- **원인 1**: API가 `@RequestParam("content")` → URL 쿼리 스트링에서 찾음. JSON 본문은 보지 않음
  - 해결 A: `POST .../dirty/502?content=OMGGGG`
  - 해결 B: `@RequestBody MemoUpdateRequest request`로 변경 (수정 데이터는 본문이 실무 방식)
- **원인 2**: JSON 마지막 항목 뒤 쉼표 → JSON 문법 오류 (자바 코드 습관)

### 400 오류 구분표

| 메시지 | 원인 |
|---|---|
| `Required request parameter '...' is not present` | `@RequestParam`인데 쿼리 스트링에 값 없음 |
| `Required request body is missing` | `@RequestBody`인데 본문 없음 |
| `JSON parse error` | JSON 문법 오류 (쉼표, 따옴표) |
| `Content-Type 'text/plain' is not supported` | `Content-Type: application/json` 누락 |
