# 평가표 기준 최종 검수

검수일: 2026-11-29 KST. 저장된 실제 증빙을 기준으로 검수했다. AWS 재로그인과 삭제 후 확인은 아직 완료하지 않았다.

| 평가 항목 | 확인 근거 | 판정 |
| --- | --- | --- |
| VPC / Subnet / IGW / 기본 경로 | architecture.png, evidence/01-vpc-subnet.jpg, 02-public-route.jpg | 증빙 확보 |
| SSH / Nginx / localhost / 인터넷 아웃바운드 | evidence/verification-20261128-225846.txt | 성공 로그 확보 |
| HTTP 80 및 SSH 소스 제한 | 구축 기록에는 80 전체 공개, 22 개인 IP /32. 04-ec2-security.jpg는 규칙 전체가 잘림 | SG 인바운드 전체 화면 추가 필요 |
| IAM 최소권한 | 구축 기록의 codyssey-lab / CodysseySeoulLabPolicy, 관리자 정책 미부여 | 정책 원문과 연결 정책 목록 캡처 추가 필요 |
| 외부 접속 B 방식 | README의 URL, 성공 로그, 05-external-health.jpg | 200 및 OK 근거 확보 |
| 트러블슈팅 6단계 | troubleshooting.md 및 실패·성공 로그 | 기록 완료 |
| EC2 / EBS / EIP / IGW / VPC 정리 | cleanup-checklist.md에 실제 ID와 순서 기록 | 실제 삭제와 잔존 조회 미완료 |
| 평가표 항목 2~4 설명 | evaluation-guide.md 및 발표 자료의 발표자 노트 | 준비 완료 |
| 보너스 | HTTPS / Docker | 미구현 |

## 발표 자료

[13장 동료평가 발표 자료](https://chatgpt.com/space/page_15926a923de08191903c119478375dc2)

평가표 순서로 구성했으며 각 장에 설명용 발표자 노트를 넣었다. 삭제 대기 상태는 6·13장에, 추가 보안 증빙 대기는 5·13장에 명시했다. 실제 작업 후에만 상태를 완료로 변경한다.

## 로그인 후 진행할 작업

1. IAM 사용자 codyssey-lab으로 서울 리전에 접근한다.
2. sg-0bd906cf0a1e7cf8a의 인바운드 규칙 전체를 캡처한다.
3. IAM에 접근 권한이 있다면 사용자 연결 정책과 인라인 정책 원문을 캡처한다. 조회 불가 자체를 관리자 권한으로 해결하지 않는다.
4. 실습 리소스 ID와 현재 연결 관계를 다시 확인하고 삭제 대상 목록을 확정한다.
5. 삭제 실행 직전 확인 후 EC2를 종료하고 EBS 잔존, EIP 할당 목록을 확인한다.
6. 실습 SG·키페어·IGW·Subnet·Route Table·VPC를 정리하고 종료/삭제 증빙을 남긴다.
7. Billing 조회 가능 계정에서 사용 내역을 확인한다. 기존 사용료와 반영 지연을 고려하며 비용 0원을 추정하지 않는다.
8. README, 정리 체크리스트, 발표 자료의 대기 문구를 실제 확인 결과로 갱신한다.

기존 기본 VPC vpc-03307e059c46ceb7f와 공용 DHCP 옵션은 삭제 대상이 아니다. EIP/NAT/ALB/RDS는 실습 중 생성하지 않았으며, 미생성과 최종 조회 결과를 구분한다.

## 설명 검토에 사용한 AWS 문서

- [인터넷 게이트웨이와 서브넷 연결](https://docs.aws.amazon.com/vpc/latest/userguide/working-with-igw.html)
- [IAM 접근 관리](https://docs.aws.amazon.com/IAM/latest/UserGuide/access.html)
- [Access denied 오류 점검](https://docs.aws.amazon.com/IAM/latest/UserGuide/troubleshoot_access-denied.html)
