# Architecture (레이어 · 모듈 · 배포 구조)

본 문서는 `websul-dev` 구현 기준으로 프로젝트의 레이어 구조, 주요 모듈, 배포(Docker) 구성을 정리한다.

---

## 1. 전체 구조 개요

### 1-1. 기술 스택
- Framework: Spring Boot (Java)
- ORM: Spring Data JPA (Hibernate)
- DB: MySQL (외부/Azure MySQL)
- Cache/Token Store: Redis
- Auth: Firebase Auth + JWT(Access/Refresh)
- Deploy: Docker / Docker Compose
- API Docs: Swagger(OpenAPI)

---

## 2. 코드 레이어(패키지) 구조

### 2-1. 패키지 트리(핵심)
```
com.web.bookstore
 ├─ api/                       # 외부 REST API Controller (Public/Admin)
 │   ├─ dto/                   # 요청/응답 DTO
 │   ├─ Public*Controller      # 인증 없이(또는 USER) 접근 가능한 API
 │   └─ Admin*Controller       # ADMIN 전용 API
 ├─ auth/                      # 로그인/토큰/인증 흐름
 │   ├─ firebase/              # Firebase 초기화 및 인증 연동
 │   ├─ AuthController
 │   ├─ AuthService
 │   └─ RefreshTokenService
 ├─ security/                  # JWT 인증 필터/토큰 생성/시큐리티 설정
 │   ├─ JwtAuthFilter
 │   ├─ JwtTokenProvider
 │   └─ SecurityConfig
 ├─ common/                    # 공통 응답/예외/에러코드/페이지네이션
 │   ├─ ApiResponse, PageResponse
 │   ├─ ApiException, ErrorCode, ErrorResponse
 │   └─ GlobalExceptionHandler
 ├─ user/                      # User 도메인(엔티티/리포지토리/컨트롤러)
 ├─ book/                      # Book 도메인(엔티티/리포지토리)
 ├─ author/                    # Author 도메인(엔티티/리포지토리)
 ├─ category/                  # Category 도메인(엔티티/리포지토리)
 └─ review/                    # Review 도메인(엔티티/리포지토리)
```

### 2-2. 레이어 책임 분리
- **Controller (`api/*`, `auth/*`, `user/*`)**
  - HTTP 요청/응답 처리
  - 요청 DTO 검증 및 상태코드 반환
- **Service (`auth/AuthService`, `auth/RefreshTokenService`)**
  - 인증/토큰 발급, 리프레시 토큰 관리 등 비즈니스 로직 수행
- **Repository (`*Repository`)**
  - JPA 기반 데이터 접근 계층
- **Domain(Entity) (`book/Book`, `review/Review` 등)**
  - DB 테이블과 매핑되는 핵심 모델
- **Security (`security/*`)**
  - JWT 필터 기반 인증 처리, Role 기반 접근 제어
- **Common (`common/*`)**
  - 예외/에러코드/표준 응답 포맷 및 페이지네이션 공통화

---

## 3. 인증/인가 구조(JWT + Firebase)

### 3-1. JWT 인증 처리 흐름
1. 클라이언트가 로그인 요청(`/api/auth/login` 또는 `/api/auth/firebase`)
2. 서버가 Access Token / Refresh Token 발급
3. 이후 요청에서 `Authorization: Bearer <ACCESS_TOKEN>` 전달
4. `JwtAuthFilter`가 토큰을 검증하고 Spring Security Context에 사용자 정보 세팅
5. `SecurityConfig`의 권한 규칙에 따라 접근 허용/차단(ROLE_USER/ROLE_ADMIN)

### 3-2. Refresh Token 관리
- Refresh Token은 재발급 요청(`/api/auth/refresh`)에서 사용
- Redis를 사용하여 토큰 저장/조회/만료 처리를 단순화(운영 관점의 안정성)

---

## 4. 표준 응답/에러 처리 구조

### 4-1. 표준 응답
- 성공 응답은 `ApiResponse` 래핑 형태로 반환
- 목록 조회는 `PageResponse` 형태로 페이지 정보 포함

### 4-2. 예외/에러 응답 통일
- `ApiException` + `ErrorCode`로 에러를 코드화
- `GlobalExceptionHandler`에서 예외를 일관된 JSON 포맷으로 변환하여 반환

---

## 5. 배포 구조(Docker / Docker Compose)

### 5-1. 구성 요소
- `backend`(Spring Boot 애플리케이션): Dockerfile 기반 이미지 빌드
- `redis`: docker-compose로 구동 (토큰/캐시 저장소)
- `mysql`: 외부(Azure MySQL) 사용 (docker-compose에 포함하지 않음)

### 5-2. 런타임 연결 구조(개념도)
```
Client (Postman/Browser)
        |
        v
   JCloud Public URL
        |
        v
 Docker Compose Network
  ├─ backend (Spring Boot)  --->  Azure MySQL (External)
  └─ redis (Token/Cache)
```

### 5-3. 설정 주입 방식
- 민감 정보(DB 비밀번호, JWT Secret, Firebase Credentials 등)는 `.env`로 주입
- GitHub에는 `.env.example`만 포함(실제 `.env`는 별도 제출)

---

## 6. 확장/유지보수 관점

- public/admin 네임스페이스 분리로 권한 정책 및 라우팅이 단순해짐
- 도메인별 패키지 분리로 리소스 추가(orders/cart 등) 확장 시 충돌 최소화
- 공통 예외/응답 포맷 통일로 프론트엔드/테스트 자동화와의 결합이 쉬움
