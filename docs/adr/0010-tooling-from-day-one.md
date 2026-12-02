# 0010. 고치기 어려운 도구는 처음부터 넣는다

- 상태: 채택
- 날짜: 2026-12-02

## 맥락

도구마다 나중에 넣는 비용이 다르다. 어떤 것은 의존성 한 줄이면 되지만, 어떤 것은 이미 쓴 코드를 전부 고쳐야 한다.

## 결정

기준: 나중에 넣으면 기존 코드를 고쳐야 하는 것은 처음부터, 그냥 추가하면 되는 것은 필요할 때.

처음부터:

| 도구 | 이유 |
|---|---|
| Error Prone, NullAway(JSpecify), Spotless | 나중에 켜면 경고·포맷 수정이 코드 전체에 쏟아진다 |
| Micrometer Tracing + OpenTelemetry, Actuator + Prometheus | 로그·메트릭 이름과 trace 전파 방식이 코드에 스며든다 |
| 구조화 로그(ECS) | 로그 작성 방식이 바뀐다 |
| Flyway | 스키마 이력은 처음부터 있어야 한다 |
| Testcontainers | 테스트가 H2 같은 대체 DB에 맞춰 쓰이는 것을 막는다 |
| Spring Modulith, ArchUnit | 경계 위반이 쌓이면 되돌리기 어렵다 |
| gitleaks | 비밀 정보는 한 번 커밋되면 히스토리에서 지우기 어렵다 |

필요할 때: Kafka(MSA 단계), Redis, Vault, K8s 배포

로컬 인프라는 docker-compose를 두지 않고 홈 K8s에 이미 있는 MySQL, Kafka(Strimzi), Redis, Vault, Prometheus, Grafana를 쓴다.

빌드 설정은 Spring Initializr 구조(Gradle Kotlin DSL 단일 모듈, Java 25, Spring Boot 4)로 시작한다. 레포마다 모듈이 하나라 build-logic과 version catalog는 두지 않는다.

초기 세팅은 Initializr가 만드는 상태 그대로 두고, 위 도구는 하나씩 붙이면서 도구마다 커밋한다.

## 결과

- 메트릭은 Prometheus 스크레이프만 쓰고 OTLP 메트릭 내보내기는 끈다. 두 경로를 다 켜면 같은 메트릭이 두 번 쌓인다.
- 트레이스 샘플링은 기본 10%, 로컬 100%.
