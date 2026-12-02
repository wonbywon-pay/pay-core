# 로드맵

## 설계 (진행 중)

| 일차 | 주제 | 상태 |
|---|---|---|
| 1 | 모듈 경계 (money, payment, ledger, point, settlement 후보) | |
| 2 | 결제 상태 머신(UNKNOWN 포함), 멱등성, mock 은행 계약과 장애 모드, 동시성 전략, 중간 계정(clearing) | |
| 3 | 패키지 구조, ERD, 이벤트·아웃박스, 테스트 전략, 정합성 공격 도구 v0, 기술 스택 문서, 인프라, 주간 일정 | |

산출물: `docs/domain.md`, `ledger.md`, `payment.md`, `architecture.md`, `tech-stack.md`, ADR

## 미정 사항

- 영속성 기술 (JPA, Spring Data JDBC, jOOQ): 2~3일차
- 트랜잭션 격리 수준: 2일차 동시성 전략에서
- 원 미만 금액 처리 규칙: 정산 단계 ADR
- 법정 보유 한도 재확인 ([ADR-0006](adr/0006-limits-and-settlement-cycle.md))
- 계약서의 겸업·직무발명 조항 확인 후 Public 전환

## 필요할 때 붙일 것

Kafka(MSA 단계), Redis, Vault, K8s 배포(ArgoCD), mock-bank 레포
