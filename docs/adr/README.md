# Architecture Decision Records

설계 결정을 하나씩 기록한다. 새 결정은 `NNNN-제목.md`로 추가하고, 기존 결정을 뒤집을 때는 원래 문서를 고치지 않고 새 ADR에서 "대체함"으로 연결한다.

각 문서는 상태, 맥락, 결정, 고려한 대안, 결과를 담는다.

| 번호 | 제목 | 상태 |
|---|---|---|
| 0001 | [충전식 머니 기반 간편결제로 시작한다](0001-prepaid-money-payment.md) | 채택 |
| 0002 | [금액은 원 단위 long과 통화를 가진 Money 값 객체로 표현한다](0002-money-value-object.md) | 채택 |
| 0003 | [원장은 복식부기로 기록한다](0003-double-entry-ledger.md) | 채택 |
| 0004 | [원장은 INSERT만 허용하고 잔액은 파생 캐시로 둔다](0004-append-only-ledger.md) | 채택 |
| 0005 | [원장에 발생 시각과 기록 시각을 따로 남긴다](0005-bitemporal-ledger-timestamps.md) | 채택 |
| 0006 | [한도와 정산 주기는 타사 기준을 따른다](0006-limits-and-settlement-cycle.md) | 채택 (법정 한도 재확인 필요) |
| 0007 | [가맹점은 API 키, 사용자는 간단한 토큰으로 인증한다](0007-merchant-and-user-auth.md) | 사용자 인증은 0014로 대체됨 |
| 0008 | [모놀리스와 Spring Modulith로 시작해 MSA로 분리한다](0008-modular-monolith-first.md) | 채택 |
| 0009 | [DB는 MySQL 8.4 LTS를 쓴다](0009-mysql-8-4.md) | 채택 |
| 0010 | [고치기 어려운 도구는 처음부터 넣는다](0010-tooling-from-day-one.md) | 채택 |
| 0011 | [CI/CD는 홈 K8s에서 운영 중인 Jenkins 파이프라인을 그대로 쓴다](0011-ci-cd-jenkins.md) | 채택 |
| 0012 | [설정은 application.yaml에 커밋하고 비밀 정보만 밖으로 뺀다](0012-config-and-secrets-layout.md) | 채택 |
| 0013 | [트레이스와 로그를 기능 개발 전에 전역으로 깐다](0013-tracing-and-logging.md) | 채택 (트레이스 저장소 미정) |
| 0014 | [인증은 처음부터 auth 모듈로 제대로 만든다](0014-auth-module-from-start.md) | 채택 (구현 방식 미정) |
