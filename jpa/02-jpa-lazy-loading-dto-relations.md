# JPA 지연 로딩, DTO, 양방향 연관관계, 쿼리 메서드 (2026-12-21)

## 1. 지연 로딩과 프록시

### hibernateLazyInitializer의 정체

`/memos`가 엔티티를 그대로 반환했을 때 응답에 이런 필드가 보였음.

```json
"category": { "hibernateLazyInitializer": {}, "id": 1, "name": "Study" }
```

- `@ManyToOne(fetch = LAZY)` → 메모 조회 시 `category`에는 진짜 Category가 아니라 **Hibernate 프록시**가 들어감

```
memo.category = Category$HibernateProxy$xxxx   ← Category를 상속한 가짜 객체
                 ├ id = 1                       ← category_id 값이라 처음부터 앎
                 ├ hibernateLazyInitializer     ← 진짜 데이터를 불러오는 장치
                 └ (name 등은 아직 없음)
```

- 프록시는 엔티티를 **상속**해서 만듦 → 엔티티가 `final`이면 안 되는 이유
- `getName()`처럼 id 외의 값을 처음 꺼낼 때 SELECT 실행 = **프록시 초기화**
- 엔티티를 그대로 JSON으로 바꾸면 Jackson이 내부 필드까지 응답에 넣음

### 실험: 프록시 확인

```java
@Transactional(readOnly = true)
public String proxyCheck(Long memoId) {
    Memo memo = memoRepository.findById(memoId).orElseThrow();
    Category category = memo.getCategory();
    System.out.println("클래스: " + category.getClass().getName());
    System.out.println("초기화: " + Hibernate.isInitialized(category));   // false
    category.getId();                                                    // SELECT 없음
    System.out.println("초기화: " + Hibernate.isInitialized(category));   // false
    category.getName();                                                  // 이 순간 SELECT
    System.out.println("초기화: " + Hibernate.isInitialized(category));   // true
    return category.getName();
}
```

- 클래스 이름에 `$HibernateProxy` 확인 ✓
- `getId()`는 초기화 안 됨, `getName()` 순간 category SELECT ✓

### OSIV와 LazyInitializationException

- 엔티티를 컨트롤러에서 반환하면 JSON 변환은 **트랜잭션이 끝난 뒤** 일어남
- 그런데도 지연 로딩이 됐던 이유 = **OSIV(Open Session In View)** 기본 켜짐
  - 영속성 컨텍스트를 트랜잭션이 끝나도 **HTTP 응답이 끝날 때까지** 열어 둠
  - 시작 로그의 WARN: `spring.jpa.open-in-view is enabled by default...`

```
OSIV 켜짐:  [────── 영속성 컨텍스트 (요청 시작 ~ 응답 끝) ──────]
                  [── 트랜잭션 ──]
```

- `spring.jpa.open-in-view: false`로 끄고 엔티티 반환 → `LazyInitializationException: could not initialize proxy ... - no session`
  - "no session" = 프록시를 초기화하려는데 영속성 컨텍스트가 이미 닫힘

| | OSIV 켜짐 (기본) | OSIV 꺼짐 |
|---|---|---|
| 지연 로딩 범위 | 응답이 끝날 때까지 | 트랜잭션 안에서만 |
| DB 커넥션 | 응답이 끝날 때까지 붙잡음 | 트랜잭션이 끝나면 반납 |
| 개발 편의 | 편함 | 서비스에서 DTO 변환 필요 |
| 적합한 곳 | 트래픽 적은 관리자 화면 | 트래픽 많은 API 서버 |

→ spring-lab은 **OSIV 끔 + 서비스에서 DTO 변환**

## 2. DTO

### 엔티티 대신 DTO를 반환하는 이유

- 프록시 같은 내부 필드 노출
- API 응답이 엔티티 구조에 묶임 (필드 이름을 바꾸면 API도 바뀜)
- 양방향 연관관계에서 JSON 무한 루프
- OSIV를 끄면 트랜잭션 밖에서 지연 로딩 실패

```java
public record MemoResponse(Long id, String content, String categoryName) {
    public static MemoResponse from(Memo memo) {
        return new MemoResponse(
                memo.getId(),
                memo.getContent(),
                memo.getCategory() != null ? memo.getCategory().getName() : null);
    }
}
```

```java
@Service
@Transactional(readOnly = true)
public class MemoService {
    public List<MemoResponse> findAll() {
        return memoRepository.findAll().stream()
                .map(MemoResponse::from)   // 트랜잭션 안이라 지연 로딩 가능
                .toList();
    }
}
```

- DTO로 바꿔도 메모마다 category SELECT는 그대로 → **N+1은 별도 문제** (fetch join, 3주차)

### 이름 짓기

| 이름 | 용도 |
|---|---|
| `MemoCreateRequest`, `MemoUpdateRequest` | 요청 본문 |
| `MemoResponse`, `MemoListResponse`, `MemoDetailResponse` | 응답 |
| `MemoDto` (하나로 다 처리) | 처음엔 편하지만 필드가 섞이기 쉬움 |

- 팀 규칙이 우선. 새 프로젝트면 Request / Response 방식
- 위치: 기능 패키지 안에 `dto/` (`memo/dto/MemoResponse.java`)
- 중첩 record로 묶는 방식도 있음: `MemoDto.CreateRequest`, `MemoDto.Response`
- 의존 방향은 **DTO → 엔티티**만. 엔티티가 DTO를 알면(`memo.toResponse()`) API가 바뀔 때마다 엔티티를 고치게 됨

### 테이블마다 DTO 하나?

- 아님. **엔티티는 테이블마다, DTO는 API(화면)마다**
- 테이블 하나 → DTO 여러 개 (생성/수정/목록/상세)
- DTO 하나 → 테이블 여러 개 (`MemoResponse`는 memo + category)
- 모양이 같으면 같이 쓰고, 달라질 때 나누기

### record

```java
public record MemoResponse(Long id, String content, String categoryName) {}
```

- 생성자, 접근자, `equals`/`hashCode`/`toString` 자동 생성, **불변**
- Jackson, `@Valid` 검증 어노테이션 모두 지원
- Java 17+ 프로젝트에서는 DTO의 사실상 기본
- class를 쓰는 경우: Java 16 미만(레거시), 값을 나중에 채우거나 바꿔야 할 때, 상속이 필요할 때
- **엔티티는 record 불가**: 기본 생성자 필요 / `final`이면 안 됨(프록시) / 값이 바뀌어야 함(변경 감지)
  → **엔티티는 class, DTO는 record**
- 접근자는 `content()` (`getContent()` 아님)

## 3. 양방향 연관관계와 연관관계의 주인

### 테이블과 객체의 차이

```
DB: 외래 키 하나로 양쪽 조회 가능
memo.category_id ──FK──▶ category.id

객체: 방향마다 참조가 필요
Memo.category    ──▶ Category        (참조 1)
Category.memos   ──▶ List<Memo>      (참조 2)
```

- 참조가 두 개 → 어느 값으로 외래 키를 저장할지 정해야 함

### 연관관계의 주인

- **주인**: 외래 키를 관리. 이쪽 값이 바뀌어야 DB가 바뀜
- **주인이 아닌 쪽**: 읽기 전용 (`mappedBy`가 붙은 쪽)
- 주인 = **외래 키가 있는 테이블 쪽** = 일대다에서 **다(Many) 쪽**

```java
@Entity
public class Category {
    @OneToMany(mappedBy = "category")     // 주인 아님 (읽기 전용)
    private List<Memo> memos = new ArrayList<>();   // 초기화 안 하면 NPE
}
```

### 실험: 주인이 아닌 쪽에만 값 넣기

- `category.getMemos().add(memo)`만 하고 `memo.category`는 안 넣음
- 결과: **`memo.category_id`가 null**로 저장 ✓

### 편의 메서드

```java
// Memo.java
public void changeCategory(Category category) {
    this.category = category;          // 주인 쪽 (DB 반영)
    category.getMemos().add(this);     // 반대쪽 (객체 상태 맞추기)
}
```

- 주인 쪽만 넣으면 DB는 맞지만 같은 트랜잭션 안의 `category.getMemos()`에는 안 보임 → 양쪽을 함께
- 편의 메서드는 한쪽에만 둠 (양쪽에 두면 서로 호출하는 실수)

### "읽기 전용"의 의미

- **엔티티 자체는 읽기 전용이 아님** (값이 바뀌어야 변경 감지가 동작)
- 읽기 전용 = `mappedBy` 필드 하나. 리스트에 넣고 빼도 외래 키에 반영 안 됨

| 대상 | 바뀌나요? |
|---|---|
| 엔티티 | 바뀜. 다만 의미 있는 메서드로만 |
| `mappedBy` 필드 | 객체 안에서는 바뀌지만 DB에는 반영 안 됨 |
| DTO (record) | 안 바뀜 (불변) |

### setter 대신 의미 있는 메서드

- 편의 메서드는 하는 일만 보면 setter
- 하지만 엔티티에 `setXxx()`(Lombok `@Setter`, `@Data`)를 다 열어 두지 않음
  - 바뀌면 안 되는 값(`id`, `createdAt`)도 바뀔 수 있음
  - 함께 지켜야 할 규칙(양쪽 맞추기)을 호출하는 쪽이 매번 기억해야 함
  - 어디서 왜 바뀌었는지 찾기 어려움
- `changeContent()`, `changeCategory()`처럼 **바꿀 수 있는 것만 이름 있는 메서드로** → 캡슐화
- 엔티티에는 보통 `@Getter`만. 레거시의 `@Data` 엔티티는 개선 포인트

### Category.memos는 왜 있나

- category 테이블에 memos 컬럼은 없음 → DB에 저장되는 값이 아니라 **반대 방향으로 이동하는 통로**
- "카테고리의 메모들"을 꺼내는 두 방법, 실행 SQL은 같음

```java
memoRepository.findByCategoryId(categoryId);   // A: Repository (MyBatis와 비슷)
category.getMemos();                            // B: 양방향 (처음 호출 시 select * from memo where category_id = ?)
```

- B가 유용한 경우: Category **자신의 로직**에서 메모 목록이 필요할 때 (개수, "메모가 있으면 삭제 불가" 같은 규칙), 주문-주문 상품처럼 항상 함께 다루는 묶음
- **실무: 처음엔 단방향만. `@ManyToOne` 하나로 연관관계는 완성.** 반대 방향이 꼭 필요할 때 추가

### 면접 답변: 연관관계의 주인이란?

**답변**
양방향 연관관계에서 외래 키를 관리하는 쪽이다.
- 이유: DB는 외래 키 하나로 양쪽 조회가 가능하지만, 객체는 참조가 두 개 필요하다. 어느 값으로 외래 키를 저장할지 정해야 해서 한쪽만 주인으로 지정한다.
- 정하는 방법: 외래 키가 있는 테이블 쪽, 일대다에서 다(Many) 쪽(@ManyToOne). 반대쪽은 mappedBy로 읽기 전용.
- 주의: 주인이 아닌 쪽에만 값을 넣으면 외래 키가 저장되지 않는다 → 편의 메서드로 양쪽을 함께 맞춘다.

**경험**: Category.memos에만 추가했더니 memo.category_id가 null로 저장되는 것을 확인했다.

**30초 버전**
> 양방향 연관관계에서 외래 키를 관리하는 쪽입니다. DB는 외래 키 하나로 양쪽을 조회할 수 있지만 객체는 참조가 두 개라서, 어느 쪽 값으로 외래 키를 저장할지 한쪽을 정해야 합니다. 보통 외래 키가 있는 다(Many) 쪽, @ManyToOne을 주인으로 하고 반대쪽은 mappedBy로 읽기 전용이 됩니다. 실제로 주인이 아닌 쪽에만 값을 넣었더니 외래 키가 null로 저장되는 걸 확인했고, 그래서 양쪽을 함께 맞추는 편의 메서드를 씁니다.

**이어지는 질문**
- 왜 Many 쪽이 주인? → 외래 키가 Many 쪽 테이블에 있음. One 쪽을 주인으로 하면 Category를 저장할 때 memo 테이블 UPDATE가 추가로 나가서 코드와 쿼리가 따로 놂
- 양방향은 항상? → 아니요. 단방향으로 완성, 반대 방향 조회가 필요할 때만. 응답은 DTO로
- 편의 메서드 위치? → 한쪽에만

## 4. 메서드 이름 쿼리

```java
List<Memo> findByCategoryId(Long categoryId);
//  find  By  Category  Id  →  where m.category.id = ?
```

```
[동작] + [대상(선택)] + By + [조건] + [정렬(선택)]
```

| 동작 | 반환 |
|---|---|
| `findBy` | `List`, `Optional`, 엔티티 |
| `countBy` | `long` |
| `existsBy` | `boolean` |
| `deleteBy` | `void` / `long` |
| `findTop3By`, `findFirstBy` | 앞의 N개 |

| 조건 | 예시 | SQL |
|---|---|---|
| (없음) | `findByContent` | `content = ?` |
| `And`, `Or` | `findByContentAndCategoryId` | `... and ...` |
| `Containing` | `findByContentContaining` | `like '%k%'` |
| `StartingWith` | `findByContentStartingWith` | `like 'k%'` |
| `GreaterThan`, `LessThan` | `findByIdGreaterThan` | `id > ?` |
| `Between` | `findByIdBetween` | `between ? and ?` |
| `In` | `findByIdIn` | `in (...)` |
| `IsNull`, `IsNotNull` | `findByCategoryIsNull` | `is null` |
| `OrderBy...Desc` | `findByCategoryIdOrderByIdDesc` | `order by id desc` |

- 연관 엔티티 필드: `findByCategoryName` → category와 **JOIN**
- `findByCategoryId`는 JOIN 없이 `where category_id = ?`
- **이름 오타는 앱 시작 시 바로 실패** (`No property 'contnet' found for type 'Memo'`) → MyBatis XML 오타는 실행할 때 알 수 있었음

### 이름이 길어지면 @Query + JPQL

```java
@Query("select m from Memo m where m.category.name = :name and m.content like %:keyword%")
List<Memo> search(@Param("name") String name, @Param("keyword") String keyword);
```

| | SQL | JPQL |
|---|---|---|
| 대상 | 테이블, 컬럼 | **엔티티, 필드** |
| 예시 | `select * from memo where category_id = ?` | `select m from Memo m where m.category.id = :id` |

- Hibernate가 DB에 맞는 SQL로 변환 → DB를 바꿔도 JPQL은 그대로
- `@Param` 이름 명시 (`-parameters` 문제와 같은 이유)

### 선택적 조건

```java
@Query("""
        select m from Memo m
        where (:name is null or m.category.name = :name)
          and (:keyword is null or m.content like concat('%', :keyword, '%'))
        """)
```

| 상황 | 방법 |
|---|---|
| 조건 1~2개 | 메서드 이름 쿼리 |
| 조건 많음, JOIN 복잡 | `@Query` + JPQL |
| 조건이 그때그때 달라짐 | QueryDSL 등 (나중에) |

## 5. 컨트롤러에서 파라미터 받기

| 위치 | 용도 | 예시 |
|---|---|---|
| 경로 | 대상 하나 식별 | `/memos/102` |
| 쿼리 스트링 | 검색·필터·정렬·페이지 | `/memos/search?categoryName=Study&keyword=JPA` |
| 요청 본문(JSON) | 생성·수정 데이터 | `POST /memos` + JSON |

```java
// 조건 2~3개
@GetMapping("/memos/search")
public List<MemoResponse> search(
        @RequestParam("categoryName") String categoryName,
        @RequestParam(value = "keyword", required = false) String keyword) { ... }

// 조건이 많을 때: 검색 DTO로 묶기
public record MemoSearchRequest(String categoryName, String keyword) {}
public List<MemoResponse> search(@ModelAttribute MemoSearchRequest request) { ... }

// 생성·수정: JSON 본문
public record MemoCreateRequest(String content, Long categoryId) {}
@PostMapping("/memos")
public MemoResponse create(@RequestBody MemoCreateRequest request) { ... }
```

- `required = false`가 없으면 파라미터 없이 호출 시 400
- `defaultValue = "10"`으로 기본값
- `@PathVariable`, `@RequestParam`에는 이름 명시

## 6. 트러블슈팅

### ① PowerShell에서 JSON 전송 실패

- **문제**: `curl.exe ... -d "{\"content\":\"hello\"}"` → 400 `Unexpected character ('\' (code 92))`, `curl: (3) unmatched close brace`
- **원인**: `\"` 이스케이프는 bash/cmd 방식. PowerShell은 `\`를 이스케이프로 쓰지 않아 그대로 전달
- **해결**
  - JSON을 파일로: `curl.exe ... -d "@body.json"` (PowerShell에서 `@`는 따옴표로 감싸기)
  - `Invoke-RestMethod` + `ConvertTo-Json`
  - PowerShell 7.3+에서는 작은따옴표 `-d '{"content":"hello"}'`
  - **VS Code REST Client** + `.http` 파일 (요청을 파일로 남김, 추천)

```http
### 메모 생성
POST http://localhost:8080/memos
Content-Type: application/json

{ "content": "hello", "categoryId": 1 }
```

### ② 생성 API가 500인데 데이터는 저장됨

- **문제**: `POST /memos` → 500 `Could not write JSON: Cannot lazily initialize collection of role 'Category.memos' (no session)`
- **오류 읽기**
  - `Could not write JSON` → 요청이 아니라 **응답** 변환 단계
  - `reference chain: Memo["category"] -> Category["memos"]` → Jackson이 따라간 경로
- **원인**: 엔티티를 그대로 반환 → JSON 변환 중 양방향 컬렉션 `memos`에 접근 → OSIV가 꺼져 있어 지연 로딩 실패 (OSIV가 켜져 있었다면 무한 루프)
- **주의**: 저장 트랜잭션은 이미 커밋 → **500인데 데이터는 들어감** → 재요청 시 중복 생성 위험
- **해결**: 서비스에서 DTO(`MemoResponse`)로 변환해 반환. 필요 없는 양방향(`Category.memos`)은 제거도 고려

### ③ 오류 응답에 stack trace 노출

- devtools가 개발 편의를 위해 오류 응답에 `"trace"`를 포함
- devtools는 `developmentOnly`라 jar 빌드(Docker)에서는 빠짐
- 실무에서는 `@RestControllerAdvice`로 오류 응답 모양을 직접 정함

> 정리: 엔티티를 API 응답으로 그대로 반환하면 지연 로딩, 양방향 순환, 내부 필드 노출 문제가 생긴다. 조회든 생성이든 응답은 트랜잭션 안에서 DTO로 만들어 반환한다.
