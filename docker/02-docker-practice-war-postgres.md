# Docker 실습: Spring MVC(war) + PostgreSQL (2026-12-15)

기존 Spring MVC(Java 8, war) 프로젝트와 PostgreSQL을 Docker Compose로 함께 띄운 실습 기록.

## 1. 최종 구성

```
docker-test/
├── Dockerfile
├── docker-compose.yml
├── .env               ← Git 제외
├── .env.example
├── .gitignore
├── ac.war             ← Git 제외 (회사 코드)
└── initdb/            ← Git 제외 (데이터 포함 가능)
    └── 01-init.sql
```

### Dockerfile

```dockerfile
FROM tomcat:9.0-jre8
COPY ac.war /usr/local/tomcat/webapps/ac.war
```

- war는 Eclipse에서 직접 Export → 빌드는 Docker 밖에서, 이미지에는 war만 담음
- 접속: `localhost:8080/ac` (`ROOT.war`로 복사하면 `localhost:8080/`)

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
      - "6543:5432"
    volumes:
      - db-data:/var/lib/postgresql
      - ./initdb:/docker-entrypoint-initdb.d
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U ${POSTGRES_USER} -d ${POSTGRES_DB}"]
      interval: 5s
      retries: 10

  app:
    build: .
    ports:
      - "8080:8080"
    depends_on:
      db:
        condition: service_healthy

volumes:
  db-data:
```

### .env / .gitignore

```
# .env
POSTGRES_DB=...
POSTGRES_USER=...
POSTGRES_PASSWORD=...
```

```
# .gitignore
.env
*.war
initdb/
```

## 2. 배운 개념

### Dockerfile

- **FROM 이미지 고르기**
  - war 배포 → `tomcat` 이미지 (Tomcat + Java 포함)
  - Spring Boot jar → `eclipse-temurin` 이미지 (Java만, Tomcat은 jar에 내장)
  - `eclipse-temurin`에 war를 넣으면 실행해 줄 Tomcat이 없음
- **태그 찾는 법**: Docker Hub 이미지 페이지의 Supported tags / Tags 탭에서 검색 (예: `jre8`)
  - `tomcat:9.0.123-jre8-temurin-jammy` = Tomcat 버전 / Java / Java 배포판 / OS
  - 실행만 하니 `jre`면 충분
  - Tomcat 8.5는 공식 이미지에서 빠짐 → 9.0 사용 (10부터는 `jakarta`라 레거시 불가)
- **WORKDIR**
  - 내 PC 폴더가 아니라 **이미지 안의 경로**
  - 필수 아님. 지정하지 않으면 FROM 이미지 설정을 물려받음 (tomcat은 `/usr/local/tomcat`)
  - COPY에 절대 경로를 쓰면 WORKDIR과 무관
  - 확인: `docker image inspect tomcat:9.0-jre8 --format '{{.Config.WorkingDir}}'`
- **COPY가 파일을 찾는 위치** = 빌드를 실행한 폴더 (Compose의 `build: .`)
- 명령어는 대소문자 구분 없지만 대문자가 관례

### Compose

- 서비스 이름(`db`, `app`)이 컨테이너끼리의 주소 → 앱의 DB 주소는 `localhost`가 아니라 `db:5432`
- `ports`는 내 PC에서 접속할 때만 필요. 앱 → DB는 내부 네트워크로 통신
- `depends_on` + `service_healthy`: DB가 준비된 뒤 앱 실행
- `up --build`는 바뀐 서비스만 다시 만듦 → DB가 켜져 있어도 괜찮음
- 서비스 하나만: `docker compose up --build app`
- DB는 백그라운드, 앱은 로그 보면서: `up -d db` → `up --build app`

### 환경 변수 (.env)

- `docker-compose.yml`과 같은 폴더의 `.env`를 자동으로 읽음 → `${변수명}`으로 사용
- `=` 양쪽 공백 없이, 공백이나 `#`이 있으면 따옴표
- 확인: `docker compose config`
- `.env`는 Git 제외, 변수 이름만 적은 `.env.example`을 커밋
- 이미 커밋한 비밀번호는 `.gitignore` 추가 후에도 기록에 남음 → 비밀번호 교체

### PostgreSQL 이미지 초기화

- `POSTGRES_USER`/`PASSWORD`/`DB` → 사용자(슈퍼유저)와 DB 자동 생성
  - 이 사용자로 init 스크립트 실행 → init.sql에서 같은 사용자를 만들면 오류
  - `POSTGRES_USER`를 지정하면 기본 `postgres` 사용자는 없음
  - 덤프의 `OWNER TO postgres` 같은 줄은 실패 → `pg_dump --no-owner --no-privileges`
- `/docker-entrypoint-initdb.d/`의 `.sql`, `.sh`를 **파일 이름 순서대로** 실행
  - 폴더째 연결하고 `01-`, `02-`로 순서 지정 (자릿수 맞추기)
  - SQL 오류가 한 줄이라도 나면 즉시 중단 (종료 코드 3)
- **데이터 폴더가 비어 있을 때 딱 한 번만 실행**
  - 재시작, `down` → `up`, 같은 메이저 버전 이미지 교체 → 실행 안 됨, 데이터 유지
  - 로그: `Database directory appears to contain a database; Skipping initialization`
  - init.sql을 고친 뒤 다시 적용하려면 `docker compose down -v`
- 바인드 마운트한 파일이 없으면 Docker가 같은 이름의 **빈 폴더**를 만듦

### 스키마

- 구조: DB → 스키마 → 테이블. `POSTGRES_DB`는 DB까지만 만들고 기본 스키마는 `public`
- Compose에는 스키마 설정이 없음 → init.sql에서 `CREATE SCHEMA IF NOT EXISTS ...`
- 스키마 이름 없이 쿼리하는 앱이면 기본 검색 순서 지정
  - `ALTER ROLE 사용자 SET search_path TO rtls, asset, public;`
  - 또는 JDBC URL `?currentSchema=rtls`
  - 스키마끼리 같은 테이블 이름이 있으면 앞의 것이 선택됨
- 스키마별 권한: `GRANT USAGE ON SCHEMA ...`, `GRANT SELECT ON ALL TABLES IN SCHEMA ...`
- 운영 구조 옮기기: `pg_dump --schema-only --no-owner -f schema.sql`

### 볼륨 운영 시 함정

| 상황 | 결과 |
|---|---|
| `docker compose down -v` | 볼륨 삭제 → 빈 DB로 새로 생성, init 재실행 |
| 폴더 이름 변경 | 프로젝트 이름이 바뀌어 새 빈 볼륨 생성 (예전 볼륨은 `docker volume ls`에 남음) → `volumes.db-data.name`으로 이름 고정 |
| 메이저 버전 업그레이드 (16 → 17) | 데이터 형식이 달라 시작 실패 → 덤프 후 복원 필요 |

### 버전 관리 습관

- `latest` 대신 메이저 버전까지 명시하고 고정
- 메이저 업그레이드 전에 Docker Hub 문서와 릴리스 노트 확인 (블로그 예시는 예전 버전 기준인 경우가 많음)
- 이미지 설정 직접 확인
  - `docker image inspect postgres:18 --format '{{json .Config.Volumes}}'`
  - `docker image inspect postgres:18 --format '{{json .Config.Env}}'`
- 업그레이드는 로컬 Compose에서 먼저 테스트

### Dockerfile·Compose는 직접 쓰나?

- 백지보다는 출발점(공식 이미지 문서, 팀 템플릿, 프레임워크 가이드, `docker init`, AI)에서 고쳐 쓰는 게 일반적
- 그래도 각 줄을 설명할 수 있어야 함: 환경에 맞게 수정, 오류 추적, 리뷰, 면접

## 3. 트러블슈팅

### ① Compose YAML 오류

- **문제**: `yaml: line 3: mapping values are not allowed in this context`
- **원인**: `image: postgres: 18` → 콜론 뒤 공백 때문에 YAML이 키:값으로 해석
- **해결**: `image: postgres:18` (이미지 이름의 `:`는 붙여 쓰기)

### ② PostgreSQL 18 볼륨 경로 변경

- **문제**: 기존 예시대로 `/var/lib/postgresql/data`에 마운트하면 18에서 시작 실패 가능
- **원인**: 18부터 이미지의 VOLUME이 `/var/lib/postgresql`, PGDATA가 `/var/lib/postgresql/18/docker`로 변경
- **해결**: `db-data:/var/lib/postgresql`로 마운트
- **교훈**: 같은 이미지 이름이라도 버전마다 경로·동작이 다를 수 있음

### ③ Dockerfile을 찾지 못함

- **문제**: `failed to read dockerfile: open Dockerfile: no such file or directory`
- **원인**: 파일 이름이 정확히 `Dockerfile`이 아님 (Windows에서 `.txt`가 붙는 경우가 흔함)
- **해결**: `Get-ChildItem -Force`로 실제 이름 확인 후 `Rename-Item`. 탐색기에서 파일 확장명 표시 켜기
- 다른 이름을 쓰려면 Compose에 `build.dockerfile` 지정

### ④ DB 컨테이너 종료 (exit 3)

- **문제**: `dependency failed to start: container docker-test-db-1 exited (3)`, app도 `service_healthy` 미충족으로 시작 안 됨
- **원인 후보**: init 스크립트의 SQL 오류(종료 코드 3), 파일이 없어 `init.sql` 폴더가 생성됨, UTF-16 인코딩, 없는 role 참조, 없는 extension
- **확인**: `docker compose logs db`
- **해결**: 원인 수정 후 `docker compose down -v` → `up` (실패해도 데이터 폴더가 만들어져서 다음 실행에서 init을 건너뛸 수 있음)
- Windows PowerShell 5의 `>`는 UTF-16으로 저장 → `pg_dump -f 파일명` 사용

### ⑤ init.sql의 테이블이 생성되지 않음

- **확인 순서**
  1. `docker compose logs db | Select-String "init"` → 실행 여부
  2. `docker compose exec db ls -la /docker-entrypoint-initdb.d/` → 파일인지 폴더인지
  3. 로그에 `Skipping initialization` → 이미 만들어진 볼륨
  4. 다른 DB(`postgres`)를 보고 있지 않은지 → `psql -d DB이름 -c "\dt"`
- **해결**: 원인 수정 후 `down -v` → `up`

### ⑥ 앱 기동 시 데이터 부족으로 Tomcat 종료

- **해결**: DB는 그대로 두고 데이터만 넣은 뒤 앱만 재시작
  - DBeaver로 `localhost:6543` 접속 또는 `docker compose exec db psql -U 사용자 -d DB이름`
  - `docker compose up app`

### ⑦ authentication type 10

- **문제**: `PSQLException: The authentication type 10 is not supported. Check that you have configured the pg_hba.conf...`
- **원인**: 오류 메시지는 pg_hba를 가리키지만 실제 원인은 **오래된 JDBC 드라이버**
  - type 10 = SCRAM-SHA-256. PostgreSQL 14부터 기본 인증 방식
  - 42.2.0 미만 드라이버는 SCRAM 미지원
- **해결 1 (근본)**: `WEB-INF/lib`의 postgresql 드라이버를 42.x로 교체 (Java 8 지원) → war 재Export → `up --build app`
- **해결 2 (임시)**: DB를 md5로 맞추기
  - `POSTGRES_HOST_AUTH_METHOD: md5` + `command: ["postgres", "-c", "password_encryption=md5"]`
  - 그래도 실패 → initdb 단계에서 만든 사용자 비밀번호는 이미 SCRAM으로 저장돼 있었음
  - 확인: `select rolname, left(rolpassword, 14) from pg_authid where rolname = '사용자';`
  - 비밀번호를 md5로 다시 저장: `SET password_encryption = 'md5'; ALTER USER 사용자 PASSWORD '...';`
  - pg_hba 확인: `select type, database, user_name, address, auth_method from pg_hba_file_rules;`
  - md5는 PostgreSQL 18에서 deprecated → 테스트용으로만
- **적용한 방법**: (직접 기록)
- **교훈**: 오류 메시지가 가리키는 곳과 실제 원인이 다를 수 있음. 버전 차이(DB 서버 vs 드라이버)를 먼저 의심

### ⑧ 공개 저장소에 올리면 안 되는 파일

- **문제**: 실습 폴더가 공개 TIL 저장소(`til/docker/docker-test`) 안에 있음
- **위험**: 회사 war, 실제 비밀번호, 고객 데이터가 담긴 덤프
- **해결**: `.gitignore`로 `*.war`, `.env`, `initdb/` 제외. TIL에는 과정만 기록

## 4. 자주 쓴 명령

| 명령 | 용도 |
|---|---|
| `docker compose up --build` | 빌드 후 실행 |
| `docker compose up --build app` | app만 다시 빌드·실행 |
| `docker compose up -d db` | DB만 백그라운드 실행 |
| `docker compose down -v` | 볼륨까지 삭제 (init 재실행) |
| `docker compose logs db` | DB 로그 |
| `docker compose config` | 환경 변수가 적용된 최종 설정 확인 |
| `docker compose exec db psql -U 사용자 -d DB이름` | 컨테이너 안에서 DB 접속 |
| `docker image inspect 이미지 --format '{{...}}'` | 이미지 설정(WORKDIR, VOLUME, ENV) 확인 |
| `docker volume ls` | 볼륨 목록 |
