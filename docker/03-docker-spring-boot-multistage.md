# Docker 실습: Spring Boot 멀티 스테이지 빌드 + PostgreSQL (2026-12-16)

Spring Boot(Gradle Kotlin DSL, Java 17) 프로젝트를 멀티 스테이지 Dockerfile로 빌드하고, Compose로 PostgreSQL과 함께 실행한 기록.

## 1. 프로젝트 생성 (start.spring.io)

| 항목 | 선택 |
|---|---|
| Project | Gradle - Kotlin |
| Language | Java |
| Spring Boot | 정식 버전 (SNAPSHOT, M, RC 제외) |
| Java | 17 |
| Dependencies | Spring Web → 이후 Spring Data JPA, PostgreSQL Driver 추가 |

### 정식 버전을 고르는 이유

```
SNAPSHOT → M1, M2 ... → RC1, RC2 ... → 정식(GA)
 개발 중     미리보기      출시 후보        안정 버전
```

- SNAPSHOT은 같은 버전 번호인데도 내용이 계속 바뀜 → 같은 결과로 다시 빌드할 수 없음
- M, RC는 기능이 바뀌거나 빠질 수 있음
- 블로그, 강의, 다른 라이브러리는 대부분 정식 버전 기준
- 미리보기 버전은 새 기능을 써 보거나 업그레이드를 준비할 때만
- 정식 버전 형식: 메이저.마이너.패치 (패치는 버그 수정이라 올려도 안전)

### Gradle Groovy vs Kotlin DSL

| | Groovy (`build.gradle`) | Kotlin (`build.gradle.kts`) |
|---|---|---|
| 의존성 | `implementation 'a:b'` | `implementation("a:b")` |
| 문자열 | 작은따옴표 가능 | 큰따옴표만 |
| plain jar 끄기 | `jar { enabled = false }` | `tasks.jar { enabled = false }` |
| IDE 지원 | 오타가 있어도 빌드해야 알 수 있음 | 자동 완성, 오류 표시가 정확함 |

- Language는 Java 그대로 두고 빌드 설정 파일만 Kotlin 문법
- Dockerfile의 COPY도 `build.gradle.kts settings.gradle.kts`로 맞춰야 함

## 2. 멀티 스테이지 Dockerfile

```dockerfile
# ---- 1단계: 빌드 ----
FROM eclipse-temurin:17-jdk AS build
WORKDIR /app

COPY gradlew .
COPY gradle gradle
COPY build.gradle.kts settings.gradle.kts ./
RUN chmod +x gradlew && ./gradlew dependencies --no-daemon || true

COPY src src
RUN ./gradlew bootJar --no-daemon -x test

# ---- 2단계: 실행 ----
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/build/libs/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
```

### .dockerignore

```
build/
.gradle/
.git/
.idea/
```

- 빌드 컨텍스트(폴더 전체)를 엔진에 넘길 때 불필요한 파일 제외 → 빌드가 빨라짐

## 3. docker build / docker run

```bash
docker build -t spring-lab:0.0.1 .
docker run --rm -p 8080:8080 spring-lab:0.0.1
```

| 부분 | 뜻 |
|---|---|
| `-t 이름:태그` | 이미지에 이름 붙이기 (없으면 ID로만 남음) |
| `.` (맨 끝) | 빌드 컨텍스트. COPY가 이 폴더에서 파일을 찾음 |
| `--rm` | 컨테이너가 멈추면 자동 삭제 |
| `-p 8080:8080` | 내 PC 포트:컨테이너 포트 |
| `-d` | 백그라운드 실행 |
| `--name` | 컨테이너 이름 지정 |
| `-e KEY=VALUE` | 환경 변수 전달 |
| `-f 파일명` | 다른 이름의 Dockerfile 사용 |
| `--entrypoint` | 실행 명령 교체 |

- 옵션은 반드시 **이미지 이름 앞에**. 뒤에 쓰면 컨테이너 안에서 실행할 명령으로 넘어감
- `-d`로 띄운 컨테이너 관리: `docker ps`, `docker logs -f 이름`, `docker stop 이름`, `docker rm 이름`

## 4. 이미지 저장 위치와 확인

- 이미지는 프로젝트 폴더가 아니라 Docker 엔진의 저장 공간에 있음
  - Windows: WSL2 가상 디스크(.vhdx) 안. Docker Desktop Settings → Resources → Advanced → Disk image location
  - 리눅스: `/var/lib/docker` (직접 건드리지 않기)

| 명령 | 용도 |
|---|---|
| `docker images` | 이미지 목록과 크기 |
| `docker history 이미지` | 레이어별 크기 |
| `docker system df` | 이미지·컨테이너·볼륨·빌드 캐시 용량 |
| `docker image prune` | 이름 없는(`<none>`) 이미지 삭제 |
| `docker builder prune` | 빌드 캐시 삭제 |
| `docker save -o 파일.tar 이미지` / `docker load -i 파일.tar` | 이미지를 파일로 옮기기 (폐쇄망 서버) |

- `docker images`의 두 크기
  - DISK USAGE: 풀어서 디스크에 저장된 실제 용량
  - CONTENT SIZE: 압축된 크기. push/pull 때 네트워크로 오가는 양

## 5. 레이어

- 레이어 = 그 명령이 파일 시스템에 가한 **변경분**(추가·수정·삭제된 파일 묶음)
- 투명 필름을 겹치듯 쌓아서 하나의 파일 시스템처럼 보여 줌
- 각 레이어는 읽기 전용, 내용으로 계산한 해시로 구분
- 이미지 = 레이어 묶음 + 설정 정보(실행 명령, 포트, 환경 변수)
- **파일을 바꾸는 명령만 레이어를 만듦**
  - 레이어 생성: `FROM`, `COPY`, `RUN`, `ADD`
  - 설정만 변경 (`docker history`에서 0B): `WORKDIR`, `ENV`, `EXPOSE`, `ENTRYPOINT`, `CMD`
- 장점
  - 캐시: 바뀌지 않은 레이어는 재사용
  - 공유: 같은 베이스 이미지 레이어는 디스크에 한 번만 저장, pull할 때도 바뀐 레이어만 받음
- 컨테이너 실행 시 맨 위에 **쓰기 레이어**가 추가됨
  - 실행 중 생긴 파일은 여기에만 기록 → 컨테이너를 지우면 사라짐 → 그래서 볼륨이 필요
- 아래 레이어의 파일은 위에서 지워도 이미지 크기가 줄지 않음 → 같은 RUN 안에서 `&&`로 처리하거나 멀티 스테이지 사용

## 6. 레이어 캐시

컨트롤러만 바꾸고 다시 빌드했을 때:

```
FROM eclipse-temurin:17-jdk AS build             ① CACHED
WORKDIR /app                                     ② CACHED
COPY gradlew .                                   ③ CACHED
COPY gradle gradle                               ④ CACHED
COPY build.gradle.kts settings.gradle.kts ./     ⑤ CACHED
RUN ./gradlew dependencies ...                   ⑥ CACHED  ← 라이브러리 다운로드 결과 재사용
COPY src src                                     ⑦ 다시 실행 (src 변경)
RUN ./gradlew bootJar ...                        ⑧ 다시 실행
FROM eclipse-temurin:17-jre                      ⑨ CACHED
WORKDIR /app                                     ⑩ CACHED
COPY --from=build ... app.jar                    ⑪ 다시 실행 (jar 변경)
```

| 명령 | 다시 실행하는 조건 |
|---|---|
| `COPY` | 복사할 파일 내용이 바뀌었을 때 |
| `RUN` | 명령어 문자열이 바뀌었거나 위 레이어가 바뀌었을 때 |
| `FROM` | 베이스 이미지가 바뀌었을 때 |

- 한 줄이 다시 실행되면 **그 아래는 전부** 다시 실행
- 덜 자주 바뀌는 것(빌드 설정)을 위에, 자주 바뀌는 것(소스)을 아래에
- `COPY . .` 한 줄로 쓰면 코드 한 줄만 바꿔도 라이브러리부터 다시 받음
- JPA·PostgreSQL 의존성 추가 → `build.gradle.kts` 변경 → ⑤부터 캐시가 깨져 라이브러리를 다시 받음

| 상황 | 빌드 시간 |
|---|---|
| 첫 빌드 | (기록) |
| 컨트롤러만 수정 | (기록) |
| 의존성 추가 직후 | (기록) |

## 7. 멀티 스테이지 vs 싱글 스테이지

### 싱글 스테이지 (비교용 `Dockerfile.single`)

```dockerfile
FROM eclipse-temurin:17-jdk
WORKDIR /app

COPY gradlew .
COPY gradle gradle
COPY build.gradle.kts settings.gradle.kts ./
RUN chmod +x gradlew && ./gradlew dependencies --no-daemon || true

COPY src src
RUN ./gradlew bootJar --no-daemon -x test \
    && cp build/libs/*.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
```

- `ENTRYPOINT ["java", "-jar", "build/libs/*.jar"]`는 동작하지 않음 → 배열 형식은 셸을 거치지 않아 `*`를 풀어 주지 않음 → RUN에서 `cp`로 이름 고정

```bash
docker build -t spring-lab:multi .
docker build -f Dockerfile.single -t spring-lab:single .
docker images spring-lab
docker run --rm --entrypoint ls spring-lab:single /app
docker run --rm --entrypoint ls spring-lab:multi /app
```

### 실측 결과

| 방식 | 디스크 용량 | 전송 크기(압축) | 이미지 안의 /app |
|---|---|---|---|
| 싱글 (JDK) | 1.19GB | 426MB | src, build, gradle, gradlew, app.jar |
| 멀티 (JRE) | 466MB | 128MB | app.jar |

→ 빌드 도구(JDK, Gradle)와 소스를 최종 이미지에서 제외해 전송 크기 약 70% 감소

### 세 가지 방식 비교

| | 밖에서 빌드 후 jar만 | 싱글 스테이지 | 멀티 스테이지 |
|---|---|---|---|
| 빌드 환경이 파일에 기록됨 | ✗ | ✓ | ✓ |
| 어디서든 같은 결과로 빌드 | ✗ | ✓ | ✓ |
| 최종 이미지 크기 | 작음 | 큼 | 작음 |
| 최종 이미지에 소스·Gradle·JDK | 없음 | 있음 | 없음 |

- Docker 안에서 빌드하는 이유 → 빌드 환경을 코드로 기록, 어디서든 같은 결과
- 그걸 멀티 스테이지로 하는 이유 → 빌드 도구는 버리고 실행에 필요한 것만 담은 작고 안전한 이미지
- 다른 언어도 같은 원리: Node(빌드) → Nginx + 정적 파일, Go(컴파일) → 실행 파일 하나

## 8. PostgreSQL 연결 (Compose)

### docker-compose.yml

```yaml
services:
  db:
    image: postgres:18
    environment:
      POSTGRES_DB: ${POSTGRES_DB}
      POSTGRES_USER: ${POSTGRES_USER}
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD}
    ports:
      - "5432:5432"
    volumes:
      - db-data:/var/lib/postgresql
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
      SPRING_JPA_HIBERNATE_DDL_AUTO: update
    depends_on:
      db:
        condition: service_healthy

volumes:
  db-data:
```

### 환경 변수 → Spring 설정 이름 규칙

```
SPRING_DATASOURCE_URL          → spring.datasource.url
SPRING_JPA_HIBERNATE_DDL_AUTO  → spring.jpa.hibernate.ddl-auto
```

- 대문자, 점(`.`)과 하이픈(`-`)은 밑줄(`_`)로
- 로컬 개발용 값은 `application.yml`, Docker에서는 환경 변수로 덮어쓰기
  - IntelliJ에서 실행 + `docker compose up -d db` → `localhost:5432`
  - Compose로 실행 → 환경 변수가 덮어써서 `db:5432`

### ddl-auto

- PostgreSQL 같은 외부 DB에서 Spring Boot는 기본적으로 테이블을 만들지 않음
- 연습용으로 `update` 사용
- 운영에서는 `none`/`validate` + Flyway 같은 마이그레이션 도구 (테이블 구조가 예상치 못하게 바뀔 수 있음)

### 확인용 코드 (memo 패키지)

```
src/main/java/com/example/기본패키지/
├── SpringLabApplication.java
├── HelloController.java
└── memo/
    ├── Memo.java
    ├── MemoRepository.java
    └── MemoController.java
```

- `@SpringBootApplication` 클래스와 **같은 패키지 또는 하위 패키지**에 있어야 스캔됨
- 패키지 이름에는 하이픈 불가 → `spring_lab` 등으로 바뀜
- Spring Boot 3 이상은 `javax.persistence`가 아니라 **`jakarta.persistence`**
- 의존성 추가 후 IntelliJ에서 Gradle 새로고침
- PowerShell에서는 `curl` 대신 `curl.exe`

### 볼륨 확인 결과

- `docker compose down` → `up`: 데이터 유지 ✓
- `docker compose down -v` → `up`: 데이터 삭제 ✓

## 9. 어제는 인증 오류가 났는데 오늘은 왜 안 났나

- 실제로 PostgreSQL과 인증을 주고받는 건 Spring Boot가 아니라 **JDBC 드라이버**
- `runtimeOnly("org.postgresql:postgresql")`에 버전을 적지 않음 → Spring Boot의 **의존성 관리(BOM)** 가 버전을 정해 줌
- 최신 Spring Boot는 SCRAM-SHA-256을 지원하는 최신 42.x 드라이버를 넣어 줌
- 어제 war에는 오래된 드라이버(42.2.0 미만)가 들어 있어서 SCRAM 인증 실패

> 어제 war는 오래된 PostgreSQL JDBC 드라이버가 들어 있어서 SCRAM 인증을 못 했고, 오늘은 Spring Boot의 의존성 관리가 SCRAM을 지원하는 최신 드라이버를 넣어 줘서 문제가 없었다.

```bash
./gradlew dependencyInsight --dependency postgresql --configuration runtimeClasspath
```

- 실제 들어온 드라이버 버전: (기록)
- 면접 질문 "Spring Boot에서 라이브러리 버전을 왜 안 적어도 되나?" → 서로 호환되는 버전 묶음을 Boot가 관리

## 10. 트러블슈팅 체크 (오늘 만날 수 있었던 것들)

| 증상 | 원인 | 해결 |
|---|---|---|
| `gradlew: not found`, `bad interpreter` | Windows CRLF 줄바꿈 | `.gitattributes`에 `gradlew text eol=lf` |
| COPY에서 `build.gradle` 없음 | Kotlin DSL은 `.kts` | COPY 파일명 수정 |
| COPY에서 jar가 여러 개 | `-plain.jar` 생성 | `tasks.jar { enabled = false }` |
| 5432 포트 충돌 | 다른 PostgreSQL이 사용 중 | 다른 Compose 내리기 또는 `"5433:5432"` |
| IntelliJ 실행 시 DB 접속 실패 | DB 정보가 Compose 환경 변수에만 있음 | `application.yml`에 로컬 접속 정보 |
