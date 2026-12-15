# Docker 기본 개념 정리 (2026-12-14)

## 1. 핵심 용어

| 용어 | 설명 |
|---|---|
| 이미지 | 앱 실행에 필요한 것(OS 라이브러리, 런타임, jar, 설정)을 묶은 읽기 전용 패키지. 한 번 만들면 바뀌지 않음 |
| 컨테이너 | 이미지를 실행한 것. 이미지 : 컨테이너 = 클래스 : 객체 |
| Dockerfile | 이미지를 만드는 순서를 적은 파일 |
| 레지스트리 | 이미지 저장소 (Docker Hub, AWS ECR, GHCR) |
| 볼륨 | 컨테이너가 지워져도 남아야 하는 데이터를 저장하는 공간 |
| Compose | 여러 컨테이너를 파일 하나로 정의하고 한 번에 실행하는 도구 |

## 2. 작동 방식

- `docker` 명령은 클라이언트일 뿐, 실제 작업은 Docker 엔진(dockerd)이 함
- 컨테이너 = 호스트 커널을 공유하는 격리된 프로세스
  - namespace: 보이는 범위(파일, 네트워크, 프로세스) 격리
  - cgroups: 쓸 수 있는 CPU·메모리 제한
- VM은 OS를 통째로 띄우고, 컨테이너는 커널을 공유 → 가볍고 빠름
- Windows에는 이 커널 기능이 없어서 WSL2(경량 VM 위의 리눅스 커널)에서 엔진이 돌아감

## 3. Dockerfile

| 명령 | 하는 일 |
|---|---|
| `FROM` | 시작할 베이스 이미지. 유일한 필수 명령 |
| `WORKDIR` | 작업 폴더 지정 (`cd`와 같음) |
| `COPY` | 내 PC → 이미지로 파일 복사. `--from=단계명`이면 다른 빌드 단계에서 복사 |
| `RUN` | 이미지를 **만들 때** 실행 (결과가 이미지에 저장됨) |
| `EXPOSE` | 사용하는 포트를 **표시만** 함. 실제로 열지 않음 |
| `ENTRYPOINT` / `CMD` | 컨테이너가 **시작될 때마다** 실행. CMD는 `docker run` 인자로 덮어쓸 수 있음 |
| `ENV` / `ARG` | 환경 변수 / 빌드할 때만 쓰는 변수 |

- **레이어 캐시**: 명령 한 줄 = 레이어 하나. 바뀐 줄부터 아래만 다시 실행
  → 자주 바뀌는 것(소스 코드)일수록 아래에 둔다
- **멀티 스테이지 빌드**: 1단계(JDK)에서 jar 빌드 → 2단계(JRE)로 jar만 복사. 최종 이미지가 작아짐
- 앱 빌드를 Dockerfile 안에서 할지는 선택
  - 밖에서 jar를 만들고 Dockerfile은 담기만 (CI에서 흔함)
  - 안에서 빌드까지 (어디서든 같은 결과)
  - 실행 명령을 안 쓰면 FROM 이미지의 명령을 물려받음 (예: postgres + 초기화 SQL)

## 4. 포트 매핑

```bash
docker run -p 9000:8080 myapp   # 호스트포트:컨테이너포트
```

- 컨테이너는 격리된 네트워크라 `-p`로 바깥과 연결해야 접속 가능
- 두 숫자는 달라도 됨 → 같은 앱 여러 개 띄우기, 포트 충돌 피하기
- **컨테이너끼리는 포트 매핑 없이** `서비스이름:내부포트`로 통신 (예: `db:5432`)

## 5. 자원 사용

- 기본은 **공유**. VM처럼 미리 나눠 두지 않고 쓰는 만큼 씀
- 한 컨테이너가 폭주하면 다른 컨테이너도 영향 → 상한선 설정

```bash
docker run --memory=1g --cpus=1.5 myapp
```

- 상한선은 "최대치"일 뿐 미리 떼어 두는 게 아님
- 메모리 초과 → 그 컨테이너만 OOM Kill / CPU 초과 → 느려짐
- Java: `-XX:MaxRAMPercentage=75`로 컨테이너 메모리 기준 힙 비율 지정
- 확인: `docker stats`
- Kubernetes의 requests(최소 보장) / limits(최대치)로 이어짐

## 6. WAS와 DB 구성

- 원칙: **컨테이너 하나에 역할 하나** → WAS 컨테이너, DB 컨테이너 분리
- 운영에서는 "상태 없는 WAS는 컨테이너, 데이터를 가진 DB는 컨테이너 밖"이 흔함

| 환경 | WAS | DB |
|---|---|---|
| 개발·테스트 | 컨테이너 | 컨테이너 |
| 소규모 운영 (외주) | 컨테이너 | 컨테이너 또는 직접 설치 |
| 중대규모 운영 | 컨테이너 (Kubernetes) | 관리형 DB (RDS 등) |

- 운영에서는 앞에 Nginx 컨테이너: HTTPS, 정적 파일, 로드밸런싱

## 7. 볼륨

- DB는 컨테이너에서 돌고, **데이터 파일만 서버 디스크에 저장**
- 컨테이너를 지우고 새 버전으로 띄워도 같은 볼륨을 연결하면 데이터 유지

| 방식 | 예시 | 용도 |
|---|---|---|
| 이름 있는 볼륨 | `db-data:/var/lib/postgresql/data` | DB 데이터 |
| 바인드 마운트 | `./config:/app/config` | 설정 파일 등 직접 볼 파일 |

- 볼륨 ≠ 백업. 정기 백업 필요: `docker exec db pg_dump -U lab lab > backup.sql`
- `docker compose down -v`는 **볼륨까지 삭제** → 운영에서 주의

## 8. Compose

- `docker run` 명령 여러 줄을 YAML 파일 하나로 정리
- 자동으로 해 주는 것: 네트워크 생성, 볼륨 생성, 실행 순서(`depends_on`), 빌드
- 선언적: "최종 상태"를 적어 두면 바뀐 부분만 다시 만듦 → Kubernetes와 같은 사고방식
- `docker-compose`(구버전) → `docker compose`(현재)

| 명령 | 하는 일 |
|---|---|
| `docker compose up -d` | 백그라운드 실행 |
| `docker compose up --build` | 다시 빌드 후 실행 |
| `docker compose down` | 중지·삭제 (볼륨 유지) |
| `docker compose ps` | 상태 확인 |
| `docker compose logs -f app` | 로그 보기 |

## 9. 배포 흐름

```
Dockerfile → (build) → 이미지 → (push) → 레지스트리 → (pull·run) → 운영 서버
```

1. 서버에는 Docker 엔진만 설치 (Docker Desktop은 개발 PC용)
2. 이미지를 빌드하고 버전 태그를 붙여 레지스트리에 올림 (`myapp:1.0.3`)
3. 서버에서 받아서 실행: `docker compose pull && docker compose up -d`
4. 비밀번호 등은 이미지에 넣지 않고 실행할 때 환경 변수로 주입
5. 롤백 = 이전 태그로 다시 실행

- 자동화: GitHub Actions가 build → push → 배포
- 서버 여러 대: Kubernetes가 배치·재시작·확장을 관리

## 10. Gradle Wrapper와 Windows 주의점

- Gradle: Java 빌드 도구 (의존성, 컴파일, 테스트, jar)
- `gradlew`: 정해진 Gradle 버전을 자동으로 받아 실행 → 어디서든 같은 버전
- Windows의 CRLF 줄바꿈 때문에 컨테이너에서 `bad interpreter` 오류가 날 수 있음

```
# .gitattributes
gradlew text eol=lf
*.sh    text eol=lf
```

## 11. 파일 저장 경로도 볼륨으로

- 사용자가 업로드한 파일, 서비스가 만든 파일도 컨테이너 안에 두면 교체할 때 사라짐 → 저장 경로를 볼륨으로 연결
- 앱 설정의 저장 경로와 볼륨의 컨테이너 쪽 경로가 정확히 같아야 함
- 볼륨은 그 서버 디스크에만 있음 → 서버 여러 대면 다른 서버에서 파일을 못 찾음
- 규모가 커지면 오브젝트 스토리지(S3, MinIO)에 저장하고 DB에는 경로(키)만 저장 → WAS는 상태 없는 컨테이너로 유지
- 로그는 파일보다 표준 출력(콘솔)으로 내보내는 게 기본
- `USER`로 root가 아닌 사용자로 실행하면 볼륨 폴더 쓰기 권한 문제(`Permission denied`) 주의

## 12. Docker Hub

- Docker의 기본 레지스트리. `FROM postgres:16`은 자동으로 Docker Hub에서 받아옴
- 이미지 이름: `이름:태그` (태그 생략 시 `latest` → 운영에서는 버전 명시)
  - `postgres:16` 공식 이미지 / `myname/app:1.0.0` 개인 이미지 / `ghcr.io/...` 다른 레지스트리
- 신뢰 기준: Docker Official Image, Verified Publisher. 개인 이미지는 운영에서 피하기
- GitHub와 같은 구조: 계정 → 저장소(이미지 하나) → 태그(버전), 공개/비공개, Organization
- 로그인은 비밀번호 대신 Personal access token. 서버에는 읽기 전용 토큰
- 외주 고객사 이미지는 개인 공개 저장소에 올리지 않기 (비공개 또는 고객사 레지스트리)

```bash
docker login -u myname
docker build -t myname/spring-lab:1.0.0 .
docker push myname/spring-lab:1.0.0
```

- 대안: GHCR(GitHub Actions와 연동 편함), AWS ECR, NCP Container Registry

## 13. 실행용 이미지 단계 자세히

```dockerfile
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/build/libs/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
```

- `eclipse-temurin`: Adoptium의 무료 OpenJDK 배포판 (Docker Hub 공식 이미지)
- JDK = 컴파일러 + 개발 도구 + JRE / JRE = 실행만. 실행용 이미지는 JRE면 충분
- 두 번째 FROM = 빈 새 이미지. 1단계의 소스, Gradle, 캐시는 남지 않음
- `COPY --from=build`: 1단계 이미지에서 jar만 가져와 `app.jar`로 고정
- `build/libs`에 jar가 두 개(`-plain.jar`)면 COPY 오류 → `jar { enabled = false }`
- ENTRYPOINT는 배열 형식으로: java가 종료 신호를 직접 받아 정상 종료
  (문자열 형식은 셸을 거쳐서 신호가 막히고 10초 후 강제 종료)
- 최종 이미지 = 리눅스 + JRE + app.jar. 소스 코드 없음

## 14. Tomcat과 Docker

| 방식 | 패키징 | FROM | Tomcat 위치 |
|---|---|---|---|
| Spring Boot | 실행 가능한 jar | `eclipse-temurin:17-jre` | jar 안에 내장 |
| Spring MVC (전통 방식) | war | `tomcat:9.0-jre8` | 이미지에 설치됨 |

- Spring Boot는 `spring-boot-starter-web` 안에 Tomcat이 포함 → 따로 설치 불필요
- war 방식은 Tomcat 공식 이미지의 `webapps/ROOT.war`로 복사. 실행 명령은 이미지에서 물려받음
- Tomcat 10부터 `javax` → `jakarta`. 예전 Spring MVC(Spring 5 이하)는 `tomcat:9` 계열 사용

## 15. Spring MVC(war) + PostgreSQL 실습 준비

**Eclipse에서 직접 war를 Export하던 방식 그대로 사용**

```
docker-test/
├── Dockerfile
├── docker-compose.yml
├── myapp.war
└── init.sql        (선택: 처음 DB 생성 시 한 번 자동 실행)
```

```dockerfile
FROM tomcat:9.0-jre8
COPY myapp.war /usr/local/tomcat/webapps/ROOT.war
```

- 기존에 쓰던 Tomcat·Java 버전에 맞춰 태그 선택 (예: `tomcat:8.5-jre8`)
- DB 주소의 `localhost` → `db` (컨테이너 안의 localhost는 자기 자신)
- DB 정보가 Tomcat `conf/context.xml`에 JNDI로 있다면:
  - `context.xml`도 가져와서 주소 수정
  - JDBC 드라이버 jar는 Tomcat `lib` 폴더에

```dockerfile
FROM tomcat:9.0-jre8
COPY context.xml /usr/local/tomcat/conf/context.xml
COPY postgresql-42.x.x.jar /usr/local/tomcat/lib/
COPY myapp.war /usr/local/tomcat/webapps/ROOT.war
```

- `server.xml`을 수정해서 썼다면(포트, `URIEncoding` 등) 같은 방식으로 복사
- Maven 프로젝트라면 멀티 스테이지(`maven:3.9-eclipse-temurin-8` → `tomcat:9.0-jre8`)로 빌드까지 가능
- 예상 오류: `The authentication type 10 is not supported`
  - PostgreSQL 14+ 인증 방식 변경, 오래된 JDBC 드라이버(42.2.0 미만)
  - 드라이버 업그레이드 권장, 임시로 `POSTGRES_INITDB_ARGS: "--auth-host=md5"`

## 16. 오늘 겪은 설치 문제

| 문제 | 원인 | 해결 |
|---|---|---|
| `gh: command not found` | GitHub CLI 미설치 | `winget install --id GitHub.cli` 후 터미널 재시작 |
| Virtual Machine Platform 필요 | 사용자별 설치는 관리자 권한 없음 | 관리자 PowerShell에서 `wsl --install` |
| `Wsl/CallMsi/Install/REGDB_E_CLASSNOTREG` | WSL 설치 손상 | 자동 복구, 안 되면 GitHub에서 WSL MSI 직접 설치 |
| WSL2를 시작할 수 없음 | 가상화 기능 꺼짐 | `wsl --install --no-distribution` + BIOS에서 VT-x/SVM 켜기 |

## 내일 오전 실습 체크리스트

- [ ] 기존 Spring MVC 프로젝트를 Eclipse에서 war로 Export
- [ ] DB 접속 정보 위치 확인 (war 안 설정 파일인지, Tomcat `context.xml` JNDI인지)
- [ ] 접속 주소 `localhost` → `db` 변경
- [ ] 기존 Tomcat·Java 버전 확인 → 이미지 태그 결정
- [ ] `docker-test/` 폴더에 Dockerfile, docker-compose.yml, war 배치
- [ ] `docker compose up --build` (첫 실행은 `-d` 없이 로그 보면서)
- [ ] `localhost:8080` 접속 확인, `docker stats`로 자원 사용량 확인
- [ ] 두 번째 빌드에서 `CACHED` 확인, `docker compose down` vs `down -v` 차이 확인
- [ ] 겪은 오류를 "문제 → 원인 → 해결"로 기록
- [ ] `docker/interview.md` 질문 3개 직접 답하기
