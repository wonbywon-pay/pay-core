# pay-core

원바이원 페이의 본체. 충전식 머니 기반 간편결제를 모놀리스로 시작해서 기능을 붙여 키운 뒤, 서비스를 하나씩 별도 레포로 분리해 MSA로 옮겨 가는 과정을 기록하는 학습 프로젝트입니다. 실제 돈은 다루지 않습니다.

## 범위

| 구분 | 내용 |
|---|---|
| MVP | 충전, 결제, 전체·부분 취소, 내 계좌로 출금 |
| 다음 단계 | 포인트, 복합결제, 정산, 대사, 카드 직접결제 |
| 하지 않음 | P2P 송금, 환전, 해외결제, 실제 돈 |

자세한 결정은 [docs/adr](docs/adr), 남은 설계는 [docs/roadmap.md](docs/roadmap.md)에 있습니다.

## 요구 사항

- JDK 17 이상 (Gradle 실행용). 컴파일과 테스트에 쓰는 JDK 25는 없으면 Gradle이 자동으로 내려받습니다.
- Docker (Testcontainers)

## 빌드와 실행

```bash
./gradlew build          # 컴파일, 테스트
./gradlew bootTestRun    # Testcontainers로 MySQL을 띄우고 실행
```

## DB 계정

| 계정 | 권한 | 쓰는 곳 |
|---|---|---|
| `pay_migrator` | DDL, 테이블 단위 권한 부여 | Flyway |
| `pay_app` | DB 전체 SELECT, INSERT. UPDATE, DELETE는 마이그레이션에서 테이블 단위로만 부여 | 애플리케이션 |

원장 테이블에는 UPDATE, DELETE를 주지 않습니다 ([ADR-0004](docs/adr/0004-append-only-ledger.md)).

홈서버 MySQL에는 한 번만 실행합니다 (root로):

```sql
CREATE DATABASE wonbywon;
CREATE USER 'pay_app'@'%' IDENTIFIED BY '<app 비밀번호>';
CREATE USER 'pay_migrator'@'%' IDENTIFIED BY '<migrator 비밀번호>';
GRANT SELECT, INSERT ON wonbywon.* TO 'pay_app'@'%';
GRANT ALL PRIVILEGES ON wonbywon.* TO 'pay_migrator'@'%' WITH GRANT OPTION;
```

## 커밋 전 비밀 정보 검사

```bash
brew install gitleaks
git config core.hooksPath .githooks
```
