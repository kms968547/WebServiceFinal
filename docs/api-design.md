# API Design 차이점 정리 (API-docs vs 구현(zip))

본 문서는 제출된 **API-docs.docx(설계 문서)** 와 **zip(websul-dev) 기준 실제 구현 API** 를 비교하여 차이점을 정리한다.

- 설계 문서 기준: `API-docs.docx`
- 구현 기준: `websul-dev.zip` (Spring Boot Controller + Postman Collection)

---

## 1. 큰 구조 차이

### 1-1. Base Path / 네임스페이스
- **설계 문서:** 경로 표기가 `auth/login`, `public/books` 형태로 **루트 기준**으로 작성되어 있음
- **구현:** 모든 API에 `/api` prefix를 사용하며, `public`/`admin` 네임스페이스를 분리함  
  예) `/api/public/books`, `/api/admin/books`

### 1-2. 리소스 구성 차이(도메인 범위)
- **설계 문서에 존재**하지만 **구현에 미반영**된 리소스/기능:
  - 주문(orders)
  - 판매자(sellers)
  - 장바구니(cart)
  - 찜(favorites)
  - 좋아요(likes: reviews/comments)
  - 댓글(comments)
  - 리뷰 Top 조회(`/public/books/{book_id}/reviews/top`)

- **구현에 추가**된 리소스/기능(설계 문서에는 없음):
  - 저자(authors) 리소스(관리자 CRUD + 공개 조회)
  - 카테고리(categories) 리소스(관리자 CRUD + 공개 조회)
  - 관리자 리뷰 관리(`/api/admin/reviews`)
  - Firebase 로그인(`/api/auth/firebase`)
  - 회원가입 경로가 `users/join` 대신 `/api/auth/signup`로 구현됨

---

## 2. HTTP Method 차이

설계 문서에서는 일부 수정 API가 `PATCH`로 정의되어 있으나, 구현에서는 `PUT`으로 처리된다.

- 설계: `PATCH users/me` / `PATCH admin/books/{book_id}` / `PATCH public/reviews/{review_id}`
- 구현: `PUT /api/.../{id}`

---

## 3. 상세 차이 목록

### 3-1. 설계 문서에 있으나 구현에 없는 엔드포인트(미구현)
- `DELETE books/{id}/favorites`
- `DELETE comments/{id}`
- `DELETE comments/{id}/likes`
- `DELETE reviews/{id}/likes`
- `DELETE users/me`
- `GET books/{id}/favorites/status`
- `GET favorites/me`
- `GET public/books/{id}/reviews/top`
- `GET user/me/cart`
- `GET user/me/cart/items/{id}`
- `PATCH admin/books/{id}`
- `PATCH comments/{id}`
- `PATCH public/reviews/{id}`
- `PATCH users/me`
- `POST admin/sellers`
- `POST books/{id}/favorites`
- `POST comments/{id}/likes`
- `POST orders`
- `POST public/books/{id}/reviews`
- `POST review/{id}/comments`
- `POST reviews/{id}/likes`
- `POST user/me/cart/items`
- `POST user/me/cart/items/{id}`
- `POST users/join`
- `POST users/me/password`

### 3-2. 구현에 있으나 설계 문서에 없는 엔드포인트(추가 구현/변경)
- `DELETE admin/authors/{id}`
- `DELETE admin/categories/{id}`
- `DELETE admin/reviews/{id}`
- `GET admin/authors/{id}`
- `GET admin/books/{id}`
- `GET admin/categories/{id}`
- `GET admin/reviews/{id}`
- `GET health`
- `GET public/authors`
- `GET public/authors/{id}`
- `GET public/categories`
- `GET public/categories/{id}`
- `GET public/reviews`
- `POST admin/authors`
- `POST admin/categories`
- `POST admin/reviews`
- `POST auth/firebase`
- `POST auth/signup`
- `POST public/reviews`
- `PUT admin/authors/{id}`
- `PUT admin/books/{id}`
- `PUT admin/categories/{id}`
- `PUT admin/reviews/{id}`
- `PUT public/reviews/{id}`

---

## 4. 주요 변경 요약(제출용 코멘트)

1) **회원가입/회원 관리 경로 변경**
- 설계: `POST users/join`
- 구현: `POST /api/auth/signup`
- 설계에 있는 `PATCH users/me`, `DELETE users/me`, `POST users/me/password`는 현재 미구현

2) **도서 수정 Method 변경**
- 설계: `PATCH admin/books/{book_id}`
- 구현: `PUT /api/admin/books/{id}`

3) **리뷰 수정 Method 변경**
- 설계: `PATCH public/reviews/{review_id}`
- 구현: `PUT /api/public/reviews/{id}`

4) **Firebase Auth 연동 추가**
- 구현에서 `POST /api/auth/firebase`가 추가됨(설계 문서에는 명시되지 않음)

5) **추가 기능(주문/장바구니/찜/좋아요/댓글) 미구현**
- 설계 문서에 포함된 고급 기능(orders/cart/favorites/likes/comments)은 제출 버전에서 제외됨  
- 한계 및 개선 계획 섹션에서 해당 항목을 확장 예정 기능으로 명시하는 것을 권장

---

---

## 5. 설계 변경 사유 및 구현 관점 설명

본 프로젝트에서는 과제 1의 API 설계를 최대한 존중하되,
**실제 서비스 구현 및 운영 관점**에서 불가피하게 일부 구조를 변경하였다.
아래는 주요 변경에 대한 사유 설명이다.

### 5-1. `/api` Prefix 및 public/admin 네임스페이스 분리

- **변경 내용**
  - 설계 문서: `/books`, `/admin/books` 등 루트 기준 경로
  - 구현: `/api/public/books`, `/api/admin/books`

- **변경 사유**
  1. 프론트엔드/외부 클라이언트에서 API와 정적 리소스를 명확히 분리하기 위함
  2. 향후 API 버저닝(`/api/v1`, `/api/v2`) 확장을 고려한 구조
  3. Spring Security 설정에서 public/admin 영역별 보안 정책을 명확히 분리하기 위함

---

### 5-2. PATCH → PUT Method 변경

- **변경 내용**
  - 설계 문서 일부 수정 API가 `PATCH`로 정의됨
  - 구현에서는 대부분 `PUT` 사용

- **변경 사유**
  1. 실제 구현에서는 전체 리소스 DTO 기반 수정이 주를 이루어 `PUT`이 더 적합
  2. 부분 수정(PATCH)에 따른 필드 nullable 처리 및 검증 복잡도 증가 방지
  3. 과제 범위 내에서 API 일관성과 구현 안정성을 우선시함

---

### 5-3. 회원 관리 API 구조 변경

- **변경 내용**
  - 설계: `users/join`, `users/me` 중심
  - 구현: 인증 중심(`/api/auth/signup`, `/api/auth/login`) 구조

- **변경 사유**
  1. 인증(Authentication)과 사용자 리소스(User Resource)의 책임 분리
  2. JWT/Firebase 인증 흐름과 자연스럽게 결합되는 구조 채택
  3. 실무에서 일반적으로 사용되는 Auth 중심 설계 방식 반영

---

### 5-4. Firebase 인증 API 추가

- **변경 내용**
  - 설계 문서에는 Firebase 로그인 경로가 명시되지 않음
  - 구현에서는 `/api/auth/firebase` 추가

- **변경 사유**
  1. 과제 요구사항에서 Firebase Auth 사용이 필수로 명시됨
  2. 기존 이메일/비밀번호 로그인과 인증 흐름을 분리하여 구현 안정성 확보
  3. Social Login 확장 가능성을 고려한 구조

---

### 5-5. 일부 리소스 미구현(orders, cart, likes 등)

- **변경 내용**
  - 설계 문서에 존재하나 실제 구현에서는 제외

- **변경 사유**
  1. 제한된 기간 내 필수 요구사항(30+ 엔드포인트, 인증/인가, 배포)을 우선 충족하기 위함
  2. 핵심 도메인(users, books, categories, reviews)에 집중하여 완성도를 높이기 위함
  3. 해당 기능들은 추후 확장 가능하도록 DB 및 구조를 고려하여 설계함

---

### 5-6. 종합 정리

본 프로젝트의 API 구조 변경은 단순한 설계 이탈이 아니라,
**실제 서비스 구현, 보안 설정, 유지보수성, 과제 요구사항 충족**을 고려한 선택이다.

설계 문서는 개념 검증 단계의 산출물이며,
최종 구현에서는 실무적 판단에 따라 구조를 조정하였다.
