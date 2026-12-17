# JPA 기초와 영속성 컨텍스트 (2026-12-17)

## 1. JPA란

**JPA = Jakarta Persistence API** (원래 이름 Java Persistence API)

- Persistence(영속성): 프로그램이 끝나도 데이터가 사라지지 않고 남는 것 → DB에 저장
- API: 동작 규칙(명세)과 인터페이스 묶음
- → **자바 객체를 DB에 저장하고 꺼내는 방법에 대한 자바 표준 규칙**

### ORM과 패러다임 불일치

```
자바 (객체)                 DB (관계형 테이블)
Memo 객체                   memo 테이블
 ├ id: Long                  ├ id bigint
 ├ content: String           ├ content varchar
 └ category → 객체 참조       └ category_id → 외래 키
```

- 객체는 **참조**로, 테이블은 **외래 키**로 연결 → 생각하는 방식이 다름(패러다임 불일치)
- MyBatis: 변환을 개발자가 SQL과 resultMap으로 직접
- ORM(Object-Relational Mapping): 이 변환을 대신 해 주는 기술. JPA는 자바 표준 ORM 규칙

> 한 줄: JPA는 자바 객체와 DB 테이블을 연결(ORM)하는 자바 표준 규칙이고, 실제 구현은 Hibernate가 한다.

### javax → jakarta로 바뀐 이유

1. JPA, Servlet 등 기업용 자바 기술 묶음 = **Java EE** (Oracle 관리, 패키지 `javax.*`)
2. 2017년 Oracle이 Java EE를 **Eclipse 재단**에 기부
3. **"Java"는 Oracle의 상표** → 이름과 `javax` 패키지를 계속 쓰거나 고칠 수 없음
4. Java EE → **Jakarta EE**, `javax.*` → **`jakarta.*`** (Jakarta EE 9, 2020년)
   - 자카르타는 인도네시아 Java 섬에 있는 수도

| | javax 시절 | jakarta 시절 |
|---|---|---|
| Spring | Spring 5, Spring Boot 2 | Spring 6, Spring Boot 3 이상 |
| Tomcat | 9 이하 | 10 이상 |

- 기능은 거의 같고 import만 바뀜 → Spring Boot 2 → 3 업그레이드가 큰 작업이 된 이유 (OpenRewrite 같은 자동 변환 도구 존재)
- 레거시 war를 `tomcat:9`에 올린 이유와 같은 맥락

## 2. JPA, Hibernate, Spring Data JPA

```
Spring Data JPA   JpaRepository (save, findById, findAll)   ← 주로 쓰는 것
      ↓ 내부에서 사용
JPA (규칙)         @Entity, EntityManager                    ← 표준 인터페이스
      ↓ 구현
Hibernate (구현)   실제 SQL 생성·실행                          ← 실제로 일하는 것
      ↓
JDBC → PostgreSQL 드라이버 → DB
```

- JDBC(규칙) ↔ PostgreSQL 드라이버(구현)와 같은 구조
- JPA 구현체: Hibernate(Spring Boot 기본), EclipseLink
- 로그의 `HHH...`는 Hibernate 로그

### EntityManager

- JPA에서 엔티티를 저장·조회·삭제하는 핵심 객체. **영속성 컨텍스트를 관리**

| Spring Data JPA | 내부 동작 |
|---|---|
| `save(memo)` | 새 엔티티면 `em.persist()`, 아니면 `em.merge()` |
| `findById(1L)` | `em.find(Memo.class, 1L)` |
| `delete(memo)` | `em.remove(memo)` |

- Repository 인터페이스만 만들어도 동작하는 이유: Spring이 `SimpleJpaRepository` 구현체를 자동으로 끼워 넣음 (MyBatis Mapper 인터페이스와 비슷)

### 오류 로그에서 층 구분하기

| 패키지 | 층 | 주로 무슨 문제 |
|---|---|---|
| `org.springframework.data...` | Spring Data JPA | 메서드 이름 쿼리, Repository 설정 |
| `jakarta.persistence...` | JPA | 엔티티 매핑 규칙 위반 |
| `org.hibernate...`, `HHH000...` | Hibernate | SQL 생성·실행, 매핑 세부 사항 |
| `org.postgresql...` | JDBC 드라이버 | 접속, 인증 |

> 한 줄: JPA는 규칙, Hibernate는 구현체, Spring Data JPA는 JPA를 편하게 쓰게 감싼 Spring 모듈. 셋은 EntityManager를 중심으로 연결된다.

## 3. 엔티티 어노테이션

```java
@Entity
@Table(name = "memos")
public class Memo {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 500)
    private String content;

    @Enumerated(EnumType.STRING)
    private MemoStatus status;

    private LocalDateTime createdAt;

    @Transient
    private String tempValue;

    protected Memo() {}
}
```

| 어노테이션 | 의미 |
|---|---|
| `@Entity` | JPA가 관리하는 클래스 |
| `@Table` | 테이블 이름 지정 (생략 시 클래스 이름) |
| `@Id` | 기본 키. 영속성 컨텍스트가 엔티티를 구분하는 기준 |
| `@GeneratedValue` | 기본 키 자동 생성 |
| `@Column` | 컬럼 이름·제약 (`name`, `nullable`, `length`, `unique`) |
| `@Enumerated(STRING)` | enum은 **이름**으로 저장 |
| `@Transient` | DB에 저장하지 않는 필드 |

- **엔티티 규칙**
  - 기본 생성자 필수 (JPA가 조회 결과로 객체를 만들 때 사용) → 보통 `protected`
  - `final` 클래스·필드 불가 (지연 로딩용 프록시가 상속해야 함)
  - `@Id` 필수
- **`@GeneratedValue` 전략**

| 전략 | 방식 |
|---|---|
| `IDENTITY` | DB 자동 증가에 맡김 (INSERT할 때 번호 부여) |
| `SEQUENCE` | DB 시퀀스에서 번호를 미리 받아 옴 |
| `AUTO` (기본) | Hibernate가 선택. 최신 Hibernate + PostgreSQL → SEQUENCE (`memo_seq` 생성) |

- **`@Enumerated`는 항상 `STRING`**: 기본값 `ORDINAL`은 순서 번호로 저장 → enum 중간에 값을 추가하면 기존 데이터 의미가 어긋남
- `@Column`의 `nullable`, `length`는 `ddl-auto`로 테이블을 **만들 때만** 반영
- `LocalDateTime`, `LocalDate`는 어노테이션 없이 사용 (`@Temporal`은 `java.util.Date`용, 거의 안 씀)

## 4. 엔티티와 테이블 구조의 주인

### 엔티티로 알 수 있는 것과 없는 것

| 알 수 있음 | 알기 어려움 |
|---|---|
| 테이블·컬럼 이름, 기본 키, 기본 타입, 외래 키 | 인덱스, 정확한 타입(`numeric(10,2)`), DEFAULT, CHECK, 트리거, 뷰, 매핑하지 않은 컬럼 |

- 엔티티 = 앱이 테이블을 **어떻게 사용하는지** 보여 주는 매핑 정보 (테이블 전체의 정답은 아님)
- 테이블에 컬럼이 30개 있어도 엔티티는 필요한 10개만 매핑해도 동작

### ddl-auto

| 설정 | 동작 | 언제 |
|---|---|---|
| `create`, `create-drop` | 시작할 때 테이블을 지우고 새로 만듦 | 테스트 |
| `update` | 엔티티와 다른 부분을 추가 (삭제는 안 함) | 개인 연습 |
| `validate` | 엔티티와 테이블이 맞는지 **검사만**, 다르면 시작 실패 | 운영 |
| `none` | 아무것도 안 함 | 운영 |

- 운영에서 `update`를 안 쓰는 이유: 의도치 않은 컬럼 추가, 이름 변경 시 새 컬럼을 추가(기존 데이터는 옛 컬럼에), 인덱스·데이터 이전 불가, 변경 이력 없음

### 두 가지 방식

- **DB 우선** (레거시, 유지보수, 외주에서 흔함): 테이블이 먼저 있고 엔티티가 맞춰 감. `@Table`, `@Column(name=...)` 활용
- **코드 우선** (새 서비스): 엔티티를 먼저 설계하지만 운영 테이블은 **Flyway/Liquibase** 마이그레이션 SQL로 관리

```
src/main/resources/db/migration/
├── V1__create_memos.sql
├── V2__add_status_column.sql
└── V3__add_index_on_created_at.sql
```

> 테이블 구조의 기준은 엔티티가 아니라 DB 자체 또는 마이그레이션 SQL. 운영에서는 `ddl-auto: validate`로 맞는지만 확인.

## 5. 영속성 컨텍스트

**엔티티를 담아 두고 관리하는 메모리 공간.** EntityManager가 가지고 있고, Spring에서는 **트랜잭션 하나 = 영속성 컨텍스트 하나**.

```
@Transactional 시작
┌──────────── 영속성 컨텍스트 ─────────────┐
│  1차 캐시                                  │
│  ┌──────┬──────────┬────────────────┐    │
│  │ @Id  │ 엔티티    │ 스냅샷(처음 상태) │    │
│  │ 1L   │ Memo@a1  │ content="hi"   │    │
│  └──────┴──────────┴────────────────┘    │
│  쓰기 지연 SQL 저장소: [INSERT..., UPDATE...] │
└───────────────────────────────────────────┘
@Transactional 끝 → flush(모아 둔 SQL 전송) → 커밋
```

### 엔티티의 네 가지 상태

```java
Memo memo = new Memo("hello");   // ① 비영속: 그냥 자바 객체
memoRepository.save(memo);       // ② 영속: 영속성 컨텍스트가 관리
em.detach(memo);                 // ③ 준영속: 관리에서 빠짐 (트랜잭션이 끝나도 준영속)
memoRepository.delete(memo);     // ④ 삭제
```

→ 아래 기능은 모두 **② 영속 상태일 때만** 동작

### 핵심 기능 네 가지

| 기능 | 내용 |
|---|---|
| **1차 캐시** | `findById`는 1차 캐시를 먼저 보고 없을 때만 DB 조회. 같은 트랜잭션 안에서만 유효 (요청 간 공유 캐시는 Redis 등으로 별도) |
| **동일성 보장** | 같은 트랜잭션에서 같은 ID로 조회하면 `a == b`가 true (MyBatis는 매번 새 객체) |
| **쓰기 지연** | `save()`해도 INSERT를 모아 뒀다가 flush 시점에 전송 |
| **변경 감지** | 1차 캐시에 들어갈 때 스냅샷 저장 → flush 시점에 비교해서 달라졌으면 UPDATE 자동 생성 |

- **flush 시점**: 트랜잭션 커밋 직전 / JPQL 실행 직전 / `em.flush()` 직접 호출
- **IDENTITY 전략은 쓰기 지연 예외**: INSERT해야 DB가 ID를 만들어 주는데 1차 캐시는 ID로 관리 → `save()` 순간 바로 INSERT
- SEQUENCE는 번호만 먼저 받고(`select nextval`) INSERT는 나중에

> 한 줄: 영속성 컨텍스트는 트랜잭션 동안 엔티티를 관리하는 메모리 공간이다. 덕분에 1차 캐시, 동일성 보장, 쓰기 지연, 변경 감지가 가능하고, 모두 엔티티가 영속 상태일 때만 동작한다.

## 6. @Transactional 실무 기준

- **서비스 계층**에 붙임 (비즈니스 로직 단위로 함께 성공/실패)
- 조회는 `readOnly = true` → 스냅샷 비교·flush 생략, 읽기용 DB로 라우팅 가능

```java
@Service
@Transactional(readOnly = true)      // 클래스 기본값: 읽기 전용
public class MemoService {
    public Memo find(Long id) { ... }

    @Transactional                   // 쓰기 메서드만 따로
    public void update(Long id, String content) { ... }
}
```

- **트랜잭션은 짧게**: 열려 있는 동안 DB 커넥션을 붙잡음(커넥션 풀 기본 10개 정도)
  - 트랜잭션 안에 넣지 말 것: 외부 API 호출, 파일 업로드, 메일 발송, 오래 걸리는 계산
- **적용 안 되는 경우** (프록시 기반이라)
  - 같은 클래스 안에서 호출 (프록시를 안 거침) ← 면접 단골
  - `private` 메서드

> 한 줄: DB 작업이 있는 서비스 메서드에 붙이되, 조회는 readOnly로, 범위는 DB 작업에만 짧게.

## 7. 실험 결과 (예상대로 동작 확인)

| 실험 | 결과 |
|---|---|
| 1. 1차 캐시 | SELECT 한 번, `a == b : true` |
| 2. 변경 감지 | `save()` 없이 "메서드 끝" 뒤에 UPDATE |
| 3. 쓰기 지연 (SEQUENCE) | `select nextval('memo_seq')` 후, INSERT는 메서드가 끝나고 모아서 |
| 4. 트랜잭션 없음 | SELECT만, UPDATE 없음 (조회 직후 영속성 컨텍스트가 닫혀 지켜보는 주체가 없음) |
| 5. readOnly | SELECT만, UPDATE 없음 (영속성 컨텍스트는 있지만 flush 안 함) |

- 실험 설정: `SPRING_JPA_SHOW_SQL`, `SPRING_JPA_PROPERTIES_HIBERNATE_FORMAT_SQL`
- 실험 4를 위해 클래스 레벨 `@Transactional` 없이 메서드마다 지정

## 8. save()와 변경 감지

| 작업 | `@Transactional` | `save()` | 이유 |
|---|---|---|---|
| 새로 저장 | 필요 | **필요** | 비영속 → 영속으로 만들어야 함 |
| 조회 후 수정 | 필요 | **불필요** | 이미 영속 상태 → 변경 감지 |
| 삭제 | 필요 | `delete()` 필요 | 명시적으로 알려야 함 |

- 조회한 엔티티에 `save()`를 또 호출해도 문제는 없음 (팀 규칙에 따라 쓰기도 함). JPA를 아는 팀은 보통 생략
- **피해야 할 패턴: 조회 없이 ID를 넣은 객체로 save()**
  - 내부적으로 merge → SELECT 후 **모든 필드로 덮어씀** → 안 채운 필드가 null로 덮어써지는 사고
- **원칙: 수정은 "조회 → 값 변경"**

> 한 줄: 쓰기는 항상 트랜잭션 안에서. 새 엔티티는 save로 영속화, 수정은 조회한 엔티티의 값만 바꿔서 변경 감지에 맡긴다.

## 9. 데이터가 없을 때

- `findById`는 없으면 오류가 아니라 **빈 `Optional`**
- `orElseThrow()` (인자 없음) → `NoSuchElementException` → **500** (실제로는 404 상황)
- 실무: 의미 있는 예외 + 한 곳에서 HTTP 응답으로 변환

```java
public class MemoNotFoundException extends RuntimeException {
    public MemoNotFoundException(Long id) {
        super("메모를 찾을 수 없습니다. id=" + id);
    }
}

Memo memo = memoRepository.findById(id)
        .orElseThrow(() -> new MemoNotFoundException(id));
```

```java
@RestControllerAdvice
public class GlobalExceptionHandler {
    @ExceptionHandler(MemoNotFoundException.class)
    public ResponseEntity<String> handleNotFound(MemoNotFoundException e) {
        return ResponseEntity.status(HttpStatus.NOT_FOUND).body(e.getMessage());
    }
}
```

- **조회 없이 대량 수정**: `@Modifying(clearAutomatically = true)` + `@Query("update ...")`
  - 영속성 컨텍스트를 거치지 않음 → 실행 후 비워야 1차 캐시의 옛 값 문제가 없음
  - 반환값 = 바뀐 행 수
- **조회 후 다른 곳에서 삭제됨**: UPDATE 결과가 0행 → Hibernate가 예외 + 롤백 (동시성 제어 `@Version`은 Redis 분산 락과 함께 나중에)

## 10. 예외와 롤백

| 예외 종류 | 예시 | 기본 동작 |
|---|---|---|
| 언체크 (`RuntimeException` 계열) | `IllegalArgumentException`, `MemoNotFoundException` | **롤백** |
| `Error` | `OutOfMemoryError` | **롤백** |
| 체크 (`Exception` 중 RuntimeException 아님) | `IOException`, `SQLException` | **커밋** |

- 체크 예외 = 컴파일러가 `throws`나 `try-catch`를 강제
- 롤백이 의미 있는 경우: **이미 무언가를 바꾼 뒤** 예외 발생 → 앞의 저장까지 취소
- 체크 예외가 커밋되는 이유: EJB 관례 (체크 = 처리 가능한 상황, 언체크 = 복구 불가)
- 실무: 비즈니스 예외는 대부분 `RuntimeException`으로. 필요하면 `rollbackFor = Exception.class`, `noRollbackFor = ...`
- **흔한 실수: 예외를 삼키면 커밋**
  - Spring은 **메서드 밖으로 던져진 예외**를 보고 결정 → 안에서 `try-catch`로 잡고 끝내면 커밋
- 실험으로 확인: 롤백 버전은 "복사 시작 기록"이 없음 / try-catch 버전은 남아 있음

> 한 줄: @Transactional은 언체크 예외와 Error가 메서드 밖으로 던져질 때만 롤백하고, 체크 예외나 안에서 잡은 예외는 커밋한다.

## 11. 연관관계 매핑 시작: @ManyToOne

### 왜 필요한가

- MyBatis: `private Long categoryId;` → 필요하면 다시 조회하거나 JOIN 직접 작성
- JPA: `private Category category;` → `memo.getCategory().getName()`이면 JPA가 SQL 실행
- 연관관계 매핑 = 이 참조가 DB의 어떤 외래 키와 연결되는지 JPA에게 알려 주는 것

### 관계 종류

| 관계 | 예시 | 어노테이션 |
|---|---|---|
| 다대일 (N:1) | 메모 여러 개 → 카테고리 하나 | `@ManyToOne` |
| 일대다 (1:N) | 카테고리 하나 → 메모 여러 개 | `@OneToMany` |
| 일대일 (1:1) | 회원 ↔ 프로필 | `@OneToOne` |
| 다대다 (N:M) | 학생 ↔ 강의 | `@ManyToMany` (실무에서 거의 안 씀) |

- 이름은 **"내 입장에서 상대가 몇 개인가"** 로 읽기
- 가장 먼저 익힐 것 = `@ManyToOne` (외래 키가 있는 쪽에 붙음 → DB 구조와 자연스럽게 맞음)

### 매핑

```java
@ManyToOne(fetch = FetchType.LAZY)
@JoinColumn(name = "category_id")
private Category category;
```

| 코드 | 의미 |
|---|---|
| `@ManyToOne` | 메모 여러 개가 카테고리 하나를 참조 |
| `@JoinColumn(name = "category_id")` | memo 테이블의 `category_id` 외래 키와 연결 |
| `fetch = FetchType.LAZY` | 카테고리는 실제로 쓸 때 조회 (지연 로딩) |

- **`@ManyToOne`에는 항상 `LAZY`**: 기본값 `EAGER`(즉시 로딩)가 N+1 문제의 주범 (3주차)
- INSERT 순서: category 먼저, memo 나중 (외래 키가 참조할 대상이 먼저 있어야 함)

→ 지연 로딩과 프록시(`hibernateLazyInitializer`)는 **내일 이어서**

## 12. 개발 환경 정리

### 소스 반영

- `down` 불필요. 바뀐 서비스만 다시 만듦
  ```bash
  docker compose up -d db          # 처음 한 번
  docker compose up --build app    # 소스 고칠 때마다
  ```
- 개발 중에는 **앱은 로컬(IDE/`./gradlew bootRun`), DB만 Docker**가 일반적
  - `developmentOnly("org.springframework.boot:spring-boot-devtools")` → 저장 시 자동 재시작
- Compose Watch: `develop.watch`에 `action: rebuild` + `docker compose watch`
- 배포 전 확인은 `docker compose up --build`로 실제 이미지에서

### application.properties vs application.yml

- 역할 같고 형식만 다름. **하나만** 남기기 (둘 다 있으면 겹치는 설정은 properties 우선)
- 요즘은 yml을 더 많이 씀 (들여쓰기 주의)
- 로컬 실행: 앱이 컨테이너 밖 → 주소는 `localhost:<바깥 포트>`
- Docker 실행: Compose 환경 변수(`SPRING_DATASOURCE_*`)가 덮어써서 `db:5432`

### .env를 Spring에서도 쓰기

- `.env`, `.gitignore`는 프로젝트 루트에 그대로. `.gitignore`는 하위 폴더 전체에 적용
- Spring Boot는 `.env`를 자동으로 읽지 않음 → import로 지정

```yaml
spring:
  config:
    import: optional:file:.env[.properties]
  datasource:
    url: jdbc:postgresql://localhost:5433/${POSTGRES_DB}
    username: ${POSTGRES_USER}
    password: ${POSTGRES_PASSWORD}
```

- `file:.env`는 **실행 위치 기준** → VS Code는 `spring-lab` 폴더를 루트로 열고 실행
- Docker에서는 `.env` 파일이 없어서 import를 건너뛰고 Compose 환경 변수가 쓰임

### VS Code Java 설정

- 확장: Extension Pack for Java, Gradle for Java, (선택) Spring Boot Extension Pack
- 로컬 JDK 17 필요: `winget install EclipseAdoptium.Temurin.17.JDK`
- `build.gradle.kts`가 있는 폴더를 루트로 열기
- 단축키: `Ctrl + .` (빠른 수정·import), `Shift + Alt + O` (import 정리)
- 꼬였을 때: `Java: Clean Java Language Server Workspace`

## 13. 트러블슈팅

### ① readOnly가 없다는 오류

- **문제**: `The attribute readOnly is undefined for the annotation type Transactional`
- **원인**: 자동 import가 `jakarta.transaction.Transactional`(JTA 표준)을 가져옴. `readOnly`는 Spring 쪽에만 있음
- **해결**: `org.springframework.transaction.annotation.Transactional`로 변경
- **교훈**: 이름이 같으면 패키지 확인. "어느 층의 기능을 쓰는지"로 고르기

| 클래스 | 써야 하는 것 | 헷갈리기 쉬운 것 |
|---|---|---|
| `@Transactional` | `org.springframework.transaction.annotation` | `jakarta.transaction` |
| `@Id` (JPA 엔티티) | `jakarta.persistence` | `org.springframework.data.annotation` |
| `List` | `java.util` | `java.awt` |

### ② Unable to determine Dialect without JDBC metadata

- **문제**: `BeanCreationException: ... entityManagerFactory ... Unable to determine Dialect without JDBC metadata`
- **원인**: 메시지는 Dialect를 말하지만 실제로는 **DB 접속 실패**. Compose는 `5433:5432`로 바꿨는데 `application.yml`은 `localhost:5432`
- **해결**: `localhost:5433`으로 수정
- **교훈**: 진짜 원인은 `Caused by:` 또는 **오류 바로 위의 WARN** (`HHH000342: Could not obtain connection...`, `Connection refused`)에서 찾기

| 메시지 | 원인 |
|---|---|
| `Connection refused` | DB가 안 떠 있거나 포트 다름 |
| `password authentication failed` | 계정·비밀번호 |
| `database "..." does not exist` | DB 이름 |
| `Could not resolve placeholder`, URL에 `${...}` | `.env`를 못 찾음 (실행 위치) |

### ③ 파라미터 이름을 알 수 없다는 오류

- **문제**: `Name for argument of type [java.lang.Long] not specified, and parameter name information not available via reflection. Ensure that the compiler uses the '-parameters' flag.`
- **원인**: Spring은 `@PathVariable Long id`를 **파라미터 이름**으로 연결하는데, 자바는 기본적으로 컴파일 시 이름을 지움
  - Docker(Gradle 빌드): Spring Boot 플러그인이 `-parameters`를 자동으로 켬 → 정상
  - VS Code 실행: Java 확장의 자체 컴파일러 → `-parameters`가 빠질 수 있음
  - Spring 6.1부터 이름 없이 찾는 대체 방법이 제거됨
- **해결**: `@PathVariable("id")`, `@RequestParam("content")`처럼 이름 명시 (또는 `./gradlew bootRun`)
- **교훈**: 같은 코드도 컴파일러·빌드 도구에 따라 다르게 동작할 수 있음 → 어디서든 같은 결과가 나오게 명시
