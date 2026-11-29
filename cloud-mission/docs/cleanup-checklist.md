# 리소스 정리 체크리스트

**상태: 미정리. 서버 실행 중. 완료 표시를 하지 않음.**

담당: 강두찬 / 서울 ap-northeast-2 / 이름 접두사: codyssey-lab

| 리소스 | 실습 리소스 ID | 현재 확인 상태 |
| --- | --- | --- |
| EC2 | i-0fd97b5579be7c32c | 실행 중, 종료 필요 |
| EBS | vol-0d7d83339d6aaf754 | 8GiB, 종료 시 삭제 예. 종료 후 잔존 확인 필요 |
| Elastic IP | 해당 없음 | 작업 중 미생성. 최종 할당 목록 확인 필요 |
| Internet Gateway | igw-008d99a5aad09b188 | VPC 연결 중 |
| Subnet | subnet-0aa7abc71fd1b6eec | 생성됨 |
| Public Route Table | rtb-0bc567ac81b4c6bb2 | 서브넷 연결 중 |
| Main Route Table | rtb-0708b59704a49c1ec | VPC 종속 기본 리소스 |
| Security Group | sg-0bd906cf0a1e7cf8a | EC2 연결 중 |
| VPC | vpc-0c04104c3c6545ae5 | 생성됨 |
| 키페어 | codyssey-lab-key | 생성됨 |
| NAT Gateway / ALB / RDS | 해당 없음 | 작업 중 미생성 |

## 정리 순서

- [ ] 외부 접속·설정 증빙 보관 및 동료의 실시간 확인 필요 여부 확정
- [ ] 실습 EC2 종료, terminated 확인 화면 보관
- [ ] EBS 루트 및 추가·미사용 실습 볼륨 잔존 확인 후 정리
- [ ] Elastic IP 할당 목록에서 실습 할당 없음 또는 Release 확인
- [ ] EC2 네트워크 인터페이스 제거 확인
- [ ] 실습 보안 그룹 및 키페어 정리
- [ ] IGW 분리 및 삭제
- [ ] Public Subnet 및 사용자 정의 Route Table 정리
- [ ] VPC 삭제, 종속 기본 리소스 제거 확인
- [ ] 추가 실습 NAT/ALB/RDS/스냅샷/로그 잔존 여부 확인
- [ ] 실습 전용 IAM 권한 정리 여부 기록
- [ ] Billing 조회 가능 계정으로 사용 내역 확인 (반영 지연을 고려해 기록)

## 종료 증빙

실제 삭제 후 각 항목에 확인 시각(KST), 결과, 캡처 경로를 추가한다. 현재 삭제 완료 근거는 없다.
기존 기본 VPC `vpc-03307e059c46ceb7f` 및 공용 DHCP 옵션은 실습 삭제 대상이 아니다.
인스턴스 Stop만으로는 정리 완료가 아니며, EBS와 공인 IP 등 잔존 여부를 별도 확인한다.
