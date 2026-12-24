# Spring Boot 프로젝트 초기 설정 체크리스트

새 프로젝트(프리랜서 외주 등)를 시작할 때 쓰는 설정 모음. 2026-12 spring-lab 실습에서 정리.

---

## 1. 프로젝트 생성 (start.spring.io)

| 항목 | 선택 | 메모 |
|---|---|---|
| Project | Gradle - Kotlin (또는 Groovy) | Dockerfile의 COPY 파일명과 맞추기 (`build.gradle.kts` / `build.gradle`) |
| Language | Java | |
| Spring Boot | **정식 버전** | SNAPSHOT, M, RC 제외 |
| Packaging | Jar | 내장 Tomcat |
| Java | 17 이상 | Docker 이미지 태그와 맞추기 |
| Artifact | 하이픈 사용 시 패키지는 `spring_lab`처럼 바뀜 | |

### 기본 의존성

```kotlin
dependencies {
    implementation("org.springframework.boot:spring-boot-starter-web")
    implementation("org.springframework.boot:spring-boot-starter-data-jpa")
    implementation("org.springframework.boot:spring-boot-starter-validation")
    runtimeOnly("org.postgresql:postgresql")              // 버전은 Spring Boot가 관리 (최신 드라이버 → SCRAM 인증 OK)
    developmentOnly("org.springframework.boot:spring-boot-devtools")
    // 선택
    // implementation("org.flywaydb:flyway-core")
    // implementation("org.flywaydb:flyway-database-postgresql")
    // compileOnly("org.projectlombok:lombok"); annotationProcessor("org.projectlombok:lombok")
}

tasks.jar { enabled = false }   // -plain.jar 생성 방지 (Dockerfile COPY *.jar 충돌 방지)
```

- 버전을 적지 않으면 Spring Boot 의존성 관리(BOM)가 호환되는 버전을 골라 줌
- 레거시 war 프로젝트의 오래된 PostgreSQL 드라이버(42.2.0 미만)는 PostgreSQL 14+ SCRAM 인증 실패 → 42.x로 교체

---

## 2. application.yml

### 공통 (`application.yml`)

```yaml
spring:
  application:
    name: my-service
  config:
    import: optional:file:.env[.properties]   # 로컬 실행 시 루트의 .env 읽기 (실행 위치 기준)
  datasource:
    url: jdbc:postgresql://localhost:${DB_PORT:5432}/${POSTGRES_DB}
    username: ${POSTGRES_USER}
    password: ${POSTGRES_PASSWORD}
  jpa:
    open-in-view: false                        # 커넥션을 응답 끝까지 붙잡지 않음. 서비스에서 DTO 변환
    hibernate:
      ddl-auto: validate                       # 운영 기본값. 로컬만 update
    properties:
      hibernate:
        default_batch_fetch_size: 100          # N+1 안전망 (100~1000, Oracle은 1000 이하)
```

### 로컬 전용 (`application-local.yml`, `spring.profiles.active=local`)

```yaml
spring:
  jpa:
    hibernate:
      ddl-auto: update
    show-sql: true
    properties:
      hibernate:
        format_sql: true
        generate_statistics: true              # "preparing N JDBC statements"로 쿼리 수 확인
logging:
  level:
    org.hibernate.orm.jdbc.bind: trace         # ? 에 바인딩된 값 확인
```

### 확인할 점

- 비밀번호는 yml에 직접 쓰지 않고 `${...}`로 (yml은 Git에 올라감)
- 로컬 실행: `localhost:<Compose 바깥 포트>` / 컨테이너 실행: Compose 환경 변수가 덮어써서 `db:5432`
- 환경 변수 → 설정 이름: `SPRING_DATASOURCE_URL` → `spring.datasource.url` (대문자, `.`/`-` → `_`)
- properties와 yml은 **하나만** 남기기 (둘 다 있으면 겹치는 값은 properties 우선)
- `ddl-auto` 운영 금지 값: `create`, `create-drop`, `update` → 운영은 `validate`/`none` + Flyway

| ddl-auto | 용도 |
|---|---|
| `create`, `create-drop` | 테스트 |
| `update` | 개인 로컬 |
| `validate` | 운영 (엔티티와 테이블이 다르면 시작 실패) |
| `none` | 운영 |

---

## 3. 메인 클래스

```java
@EnableJpaAuditing                 // BaseEntity의 @CreatedDate/@LastModifiedDate 동작
@EnableSpringDataWebSupport(pageSerializationMode = EnableSpringDataWebSupport.PageSerializationMode.VIA_DTO)
@SpringBootApplication
public class MyServiceApplication { ... }
```

- `VIA_DTO`: `Page`를 그대로 반환할 때 경고(`Serializing PageImpl instances as-is...`) 없이 안정된 JSON
- 또는 직접 `PageResponse<T>` record를 만들어 반환

---

## 4. 공통 코드

### BaseEntity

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
```

- `@CreatedDate`, `@LastModifiedDate` → `org.springframework.data.annotation`
- 로그인 기능이 생기면 `@CreatedBy`, `@LastModifiedBy` + `AuditorAware` 추가

### 예외 처리

```java
public class NotFoundException extends RuntimeException { ... }   // RuntimeException → 롤백 대상

@RestControllerAdvice
public class GlobalExceptionHandler {
    @ExceptionHandler(NotFoundException.class)
    public ResponseEntity<ErrorResponse> handleNotFound(NotFoundException e) { ... }   // 404
}
```

- `orElseThrow()`를 인자 없이 쓰지 않기 (500으로 나감)
- 오류 응답 모양을 직접 정해서 stack trace 노출 방지 (devtools는 개발 중 trace를 응답에 포함)

---

## 5. 코드 작성 규칙

### 엔티티

- 연관관계는 **전부 `fetch = FetchType.LAZY`** (`@ManyToOne` 기본값 EAGER 주의)
- 기본 생성자 `protected`, 클래스·필드 `final` 금지 (프록시)
- `@Enumerated(EnumType.STRING)` (ORDINAL 금지)
- setter(`@Setter`, `@Data`) 대신 **의미 있는 메서드**: `changeContent()`, `changeCategory()`
- 양방향은 필요할 때만. 주인은 FK가 있는 Many 쪽, 반대쪽은 `mappedBy`, 편의 메서드는 한쪽에만
- 컬렉션 필드는 `new ArrayList<>()`로 초기화, 통째로 교체하지 않기
- cascade / orphanRemoval은 자식 생명주기를 부모가 완전히 관리할 때만
- 엔티티는 class (record 불가)

### DTO

- **API 응답은 항상 DTO** (엔티티 반환 금지: 지연 로딩 오류, 양방향 순환, 내부 필드 노출)
- record 사용, 이름은 `XxxCreateRequest`, `XxxUpdateRequest`, `XxxResponse`
- 위치: 기능 패키지 안 `dto/`
- 의존 방향은 DTO → 엔티티 (`XxxResponse.from(entity)`)

### 서비스

```java
@Service
@Transactional(readOnly = true)        // 클래스 기본: 읽기 전용
public class XxxService {
    @Transactional                     // 쓰기 메서드만
    public XxxResponse create(...) { ... }
}
```

- import: `org.springframework.transaction.annotation.Transactional` (jakarta 것 아님)
- 트랜잭션 안에 외부 API 호출, 파일 업로드, 메일 발송 넣지 않기
- 수정은 "조회 → 값 변경"(변경 감지). 조회 없이 id 넣은 객체로 `save()` 금지 (merge로 null 덮어쓰기)
- 같은 클래스 내부 호출, private 메서드에는 `@Transactional` 적용 안 됨
- 체크 예외는 기본 커밋 → 비즈니스 예외는 RuntimeException으로

### 컨트롤러

- `@PathVariable("id")`, `@RequestParam("name")`처럼 **이름 명시** (`-parameters` 없는 IDE 실행 대비)
- 조회는 GET + 쿼리 스트링, 생성·수정은 `@RequestBody` + 요청 DTO
- 개인정보·토큰은 URL에 넣지 않기. 리소스 접근 시 **소유자 권한 확인**(IDOR)

### 쿼리 선택

| 상황 | 방법 |
|---|---|
| 단순 조회 | 메서드 이름 쿼리 |
| 연관 엔티티 함께 (엔티티로 받기) | JPQL `left join fetch`, `@EntityGraph` |
| 화면 표시용 (DTO로 받기) | JPQL `select new ...Dto(...)` |
| 통계·DB 전용 함수 | 네이티브 쿼리 + 인터페이스 프로젝션 |
| 조건이 바뀌는 검색 | QueryDSL |
| 목록 | `Pageable` (`org.springframework.data.domain`, `java.awt.print.Pageable` 아님) |

---

## 6. Docker

### Dockerfile (멀티 스테이지)

```dockerfile
FROM eclipse-temurin:17-jdk AS build
WORKDIR /app
COPY gradlew .
COPY gradle gradle
COPY build.gradle.kts settings.gradle.kts ./
RUN chmod +x gradlew && ./gradlew dependencies --no-daemon || true
COPY src src
RUN ./gradlew bootJar --no-daemon -x test

FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/build/libs/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75", "-jar", "app.jar"]
```

- 빌드 설정 → 의존성 → 소스 순서 (레이어 캐시)
- ENTRYPOINT는 배열 형식 (정상 종료 신호)
- 레거시 war: `FROM tomcat:9.0-jre8` + `COPY app.war /usr/local/tomcat/webapps/ROOT.war` (Tomcat 10+는 jakarta)

### .dockerignore

```
build/
.gradle/
.git/
.idea/
.env
```

### docker-compose.yml

```yaml
services:
  db:
    image: postgres:18                       # 메이저 버전 고정 (latest 금지)
    environment:
      POSTGRES_DB: ${POSTGRES_DB}
      POSTGRES_USER: ${POSTGRES_USER}
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD}
    ports:
      - "${DB_PORT:-5432}:5432"
    volumes:
      - db-data:/var/lib/postgresql          # 18부터 경로 변경 (17 이하는 /var/lib/postgresql/data)
      - ./initdb:/docker-entrypoint-initdb.d # 선택: 처음 생성 시 한 번만 실행
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U ${POSTGRES_USER} -d ${POSTGRES_DB}"]
      interval: 5s
      retries: 10

  app:
    build: .
    ports:
      - "8080:8080"
    environment:
      SPRING_DATASOURCE_URL: jdbc:postgresql://db:5432/${POSTGRES_DB}
      SPRING_DATASOURCE_USERNAME: ${POSTGRES_USER}
      SPRING_DATASOURCE_PASSWORD: ${POSTGRES_PASSWORD}
    depends_on:
      db:
        condition: service_healthy
    # deploy:
    #   resources:
    #     limits: { memory: 1g, cpus: "1.0" }

volumes:
  db-data:
    name: my-service-db-data                 # 폴더 이름이 바뀌어도 같은 볼륨 사용
```

- 확인: `docker compose config`
- 개발 중: `docker compose up -d db` + 앱은 IDE에서 실행
- 배포 전 확인: `docker compose up --build`
- 주의: `docker compose down -v`는 볼륨(DB 데이터)까지 삭제

---

## 7. Git

### .gitignore (기본 생성분에 추가)

```
.env
*.war
initdb/
```

### .env.example (커밋)

```
POSTGRES_DB=
POSTGRES_USER=
POSTGRES_PASSWORD=
DB_PORT=5432
```

### .gitattributes (Windows 개발 시)

```
gradlew text eol=lf
*.sh    text eol=lf
```

- 이미 커밋한 파일은 `.gitignore`만으로 안 빠짐 → `git rm -r --cached <경로>`
- 비밀번호·고객 데이터를 커밋했다면 기록에도 남음 → 비밀번호 교체, 필요하면 `git filter-repo`
- 외주 코드·데이터는 개인 공개 저장소 금지

---

## 8. 개발 도구

- VS Code: Extension Pack for Java, Gradle for Java, Spring Boot Extension Pack, **REST Client**
- 로컬 JDK: `winget install EclipseAdoptium.Temurin.17.JDK`
- `build.gradle.kts`가 있는 폴더를 루트로 열기
- API 테스트는 `.http` 파일로 남기기 (PowerShell curl은 JSON 따옴표 문제)

```http
### 생성
POST http://localhost:8080/memos
Content-Type: application/json

{ "content": "hello", "categoryId": 1 }
```

---

## 9. 납품 전 체크

- [ ] 운영 프로필: `ddl-auto: validate`, `show-sql` 끔, devtools 미포함(jar에서 자동 제외)
- [ ] 비밀번호·키가 코드와 이미지에 없음 (`.env`, 환경 변수로 주입)
- [ ] 이미지 태그 버전 고정 (`myapp:1.0.0`), 롤백 방법 정리
- [ ] DB 백업 방법 (`docker exec db pg_dump -U ... > backup.sql` + cron)
- [ ] 컨테이너 메모리 상한 + `-XX:MaxRAMPercentage`
- [ ] 로그는 표준 출력, 업로드 파일 경로는 볼륨(또는 오브젝트 스토리지)
- [ ] 오류 응답에 stack trace 없음
- [ ] README: 실행 방법, 환경 변수 목록, 아키텍처
