# Bookstore Backend Term Project

본 프로젝트는 과제 1에서 설계한 DB 스키마와 API 명세를 기반으로,
실제 서비스 수준의 REST API 서버를 구현하고 Docker 기반으로 배포한 개인 Term Project이다.

Spring Boot를 사용하여 백엔드를 구현하였으며,
JWT 기반 인증/인가, Firebase Auth 연동, Redis 캐시, MySQL 연동을 포함한다.

---

## 1. 프로젝트 개요

### 1-1. 문제 정의
기존 과제 1에서는 DB 설계와 API 설계만 수행하였으나,
본 프로젝트에서는 이를 실제 서비스로 동작 가능하도록 구현하고
컨테이너 기반 배포까지 완료하는 것을 목표로 한다.

### 1-2. 주요 기능
- 사용자 인증 및 인가 (JWT + Firebase Auth)
- 사용자 / 도서 / 카테고리 / 리뷰 관리 API
- Role 기반 접근 제어 (ROLE_USER / ROLE_ADMIN)
- 페이지네이션, 검색, 정렬 기능
- Redis 기반 캐시 및 토큰 관리
- Docker / Docker Compose 기반 배포
- Swagger 자동 API 문서 제공
- Postman 컬렉션 기반 API 테스트

---

## 2. 실행 방법

### 2-1. 로컬 실행 (Docker Compose)

#### 사전 요구사항
- Docker
- Docker Compose

#### 실행 절차
```bash
docker compose up -d --build
```

#### 실행 확인
```bash
curl http://localhost:8080/health
```

---

### 2-2. 로컬 직접 실행 (Docker 미사용)

#### 사전 요구사항
- JDK 21
- Gradle Wrapper

#### 실행 절차
```bash
./gradlew clean build
./gradlew bootRun
```

---

## 3. 환경변수 설명 (.env.example 기준)

| 변수명 | 설명 |
|------|------|
| AZURE_DB_URL | MySQL JDBC URL |
| AZURE_DB_USER | DB 계정 |
| AZURE_DB_PASS | DB 비밀번호 |
| JWT_SECRET | JWT 서명 키 |
| JWT_ACCESS_TTL_SECONDS | Access Token 만료 시간 |
| JWT_REFRESH_TTL_SECONDS | Refresh Token 만료 시간 |
| FIREBASE_CREDENTIALS_BASE64 | Firebase 인증 정보(Base64) |
| FIREBASE_CREDENTIALS_PATH | Firebase 인증 JSON 경로 |

---

## 4. 배포 주소

| 구분 | 주소 |
|---|---|
| Base URL | http://<JCloud_IP>:<PORT> |
| Swagger URL | http://<JCloud_IP>:<PORT>/swagger-ui |
| Health Check | http://<JCloud_IP>:<PORT>/health |

---

## 5. 인증 플로우 설명

1. 사용자는 `/auth/login` 또는 Firebase Social Login을 통해 로그인
2. 서버는 Access Token / Refresh Token 발급
3. Access Token은 Authorization Header(Bearer)에 포함
4. Role 기반으로 API 접근 제어 수행
5. Refresh Token을 통해 토큰 재발급 가능

---

## 6. 역할 / 권한 표

| Role      | 접근 가능 기능 |
|---        |            ---|
| ROLE_USER | 도서 조회, 리뷰 작성/조회, 개인 정보 조회 |
| ROLE_ADMIN | 도서/카테고리 관리, 사용자 관리, 통계 API |

---

## 7. 예제 계정

|      구분       | 계정 |
|-----------------|------|
| 일반 사용자      | k4535059@jbnu.ac.kr    
                  |   kimmn4530469!     
(ROLE_ADMIN 권한) |        N

---

## 8. DB 연결 정보 (테스트용)

|   항목    |     값      |
|-----------|-------------|
| Host      | Azure MySQL |
| Port      | 3306        |
| Database  | bookstore   |
|   User    | bookstoreadmin |
|   권한    | CRUD 가능   |

---

## 9. 엔드포인트 요약표

| Method |     URL       |      설명      | 권한 |
|--------|---------------|----------------|-----|
| POST   | /auth/login   | 로그인         | ALL |
| POST   | /auth/refresh | 토큰 재발급    | ALL |
| GET    | /users/me     | 내 정보 조회   | USER |
| GET    | /books        | 도서 목록 조회 | ALL |
| POST   | /books        | 도서 등록      | ADMIN |
| PUT    | /books/{id}   | 도서 수정      | ADMIN |
| DELETE | /books/{id}   | 도서 삭제      | ADMIN |
| POST   | /reviews      | 리뷰 작성      | USER |
| GET    | /reviews      | 리뷰 조회      | ALL |
| GET    | /health       | 헬스 체크      | ALL |

---

## 10. 성능 / 보안 고려사항

- JWT 기반 인증 및 Role 기반 접근 제어 적용
- 비밀번호 bcrypt 해시 적용
- Redis를 활용한 토큰/캐시 관리
- 페이지네이션 및 인덱스 적용으로 대용량 데이터 조회 성능 개선
- CORS 제한 설정
- 전역 예외 처리 및 일관된 에러 응답 포맷 제공
- Rate Limit 기본 정책 적용

---

## 11. 한계 및 개선 계획

- 파일 업로드(S3 등 외부 스토리지) 미구현
- 관리자 통계 API의 고도화 필요
- CI/CD 자동 배포 파이프라인 미구현
- 통합 테스트 및 부하 테스트 미흡
- 알림(Notification) 기능 미구현

향후 개선 시 위 항목을 중심으로 확장 가능하도록 설계하였다.
