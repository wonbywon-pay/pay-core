# 0012. 설정은 application.yaml에 커밋하고 비밀 정보만 밖으로 뺀다

- 상태: 채택
- 날짜: 2026-12-02

## 맥락

JPA 옵션, 커넥션 풀, Actuator 노출 같은 기본 설정이 앞으로 계속 늘어난다. 이 설정과 비밀 정보(DB 비밀번호 등)를 어디에 둘지 정해야 한다. 배포 시점에는 Vault에서 비밀 정보를 주입한다.

## 결정

- `application.yaml`은 커밋한다. 비밀이 아닌 공통 기본값을 모두 여기에 둔다. 비밀 정보 자리에는 `${PAY_DB_APP_PASSWORD}` 같은 이름만 둔다.
- 로컬 비밀 정보는 `.env`(커밋하지 않음)에서 읽는다 (`spring.config.import: optional:file:.env[.properties]`).
- 개인 PC에서만 잠깐 바꾸는 설정은 `application-local.yaml`(커밋하지 않음)에 둔다.
- 배포 환경에서는 Vault 값이 같은 이름의 환경변수로 들어와 덮어쓴다.

## 고려한 대안

- `application.yaml`을 커밋하지 않고 예시 파일만 커밋
  - 장점: 실수로 비밀 정보를 커밋할 여지가 줄어든다
  - 단점: 테스트와 CI가 설정 없이 돌지 않는다. JPA 옵션 같은 중요한 기본값이 리뷰와 이력 밖으로 빠지고, 사람마다 설정이 달라진다
- 환경별 프로파일 파일(`application-dev.yaml`, `application-prod.yaml`)을 모두 커밋
  - 장점: 환경별 차이가 레포에 다 보인다
  - 단점: 배포 환경 값은 매니페스트와 Vault가 관리하므로 같은 정보가 두 곳에 생긴다

## 결과

- 설정 변경은 코드 리뷰를 거치고 이력이 남는다.
- 비밀 정보는 `.env`, Vault 어디에도 레포에 남지 않는다. `.gitignore`와 gitleaks 훅이 2차로 막는다.
