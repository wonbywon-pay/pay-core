# 0013. 트레이스와 로그를 기능 개발 전에 전역으로 깐다

- 상태: 채택 (트레이스 저장소는 미정)
- 날짜: 2026-12-04

## 맥락

로그와 트레이스는 모든 기능에 걸친다. 기능을 만든 뒤에 붙이면 이미 쓴 로그를 다시 손봐야 하고, 그사이 쌓인 로그는 요청 단위로 추적할 수 없다. 그래서 첫 기능보다 먼저 전역 설정을 깐다.

## 결정

- 트레이스 전파는 W3C Trace Context(`traceparent`)를 쓴다.
- 모든 로그 줄에 traceId, spanId를 붙인다.
- 로그 형식
  - 로컬은 사람이 읽는 한 줄 로그
  - 배포 환경은 ECS 형식 JSON (`LOGGING_STRUCTURED_FORMAT_CONSOLE=ecs`)
- 샘플링은 로컬 100%, 배포 환경은 환경변수로 낮춘다.
- 요청 로그는 직접 만든 필터로 한 줄씩 남긴다
  - 메서드, 경로, 상태 코드, 처리 시간, traceId
  - actuator 경로는 남기지 않는다
- 민감 정보
  - 요청과 응답 본문은 로그에 남기지 않는다
  - 계좌번호 같은 값은 마스킹해서만 남긴다

## 고려한 대안

- B3 전파
  - Zipkin 기반 시스템과 맞물려야 할 때만 의미가 있다. 표준이자 OpenTelemetry 기본값인 W3C를 쓴다.
- 어디서나 JSON 로그
  - 환경 차이는 없지만 로컬에서 읽기 어렵다.
- Logstash, GELF 형식
  - 각각 Logstash, Graylog용이다. 클러스터에는 Elasticsearch(ECK)가 있어서 ECS가 맞다.
- Tomcat access log
  - 설정만으로 되지만 traceId를 붙이기 번거롭고 형식이 고정돼 있다.
- `CommonsRequestLoggingFilter`
  - 본문까지 남길 수 있는데, 결제 시스템에서는 그게 오히려 위험하다.

## 결과

- 트레이스는 만들어지지만 아직 보낼 곳이 없다. 클러스터에 Grafana는 있고 Tempo, Loki는 없다. 저장소(Tempo와 Loki, 또는 Elastic APM)는 배포 단계에서 정한다.
