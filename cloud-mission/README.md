# Hello, Cloud.

AWS 서울 리전에 직접 구성한 VPC와 EC2에서 제공하는 Nginx 웹사이트.

**상태:** 배포·통신 검증 및 외부 접속 캡처 완료 / 리소스 정리 대기.

## 접속 및 검증

- 선택 방식: **B — GET /health**
- URL: http://3.39.223.108/health
- 결과: **HTTP 200 OK**, 본문 **OK**
- 검증 시각: 2026-11-28 22:58 KST
- [전체 검증 로그](docs/evidence/verification-20261128-225846.txt)
- 2026-11-29 브라우저 재확인: /health 본문 OK 및 웹페이지 정상 표시

![외부 헬스체크](docs/evidence/05-external-health.jpg)

![웹사이트](docs/evidence/06-external-website.jpg)

| 확인 항목 | 실제 결과 |
| --- | --- |
| 외부 GET /health | 200 / OK |
| SSH 접속 | 성공, 서버 hostname 확인 |
| 초기 설치 | cloud-init: done |
| Nginx | active |
| 서버 내부 GET / | 200 |
| 서버 내부 GET /health | 200 / OK |
| 서버 → https://example.com | HTTP/2 200 |

## 구성

![AWS 아키텍처](docs/architecture.png)

서울 리전 · Amazon Linux 2023 · t3.micro 1대 · gp3 8GiB · Nginx.
HTTP 80은 전체 공개, SSH 22는 학습자 IP /32만 허용한다.
실습 IAM 사용자는 서울 EC2/VPC 관련 작업으로 제한하며 AdministratorAccess를 부여하지 않았다.

## 제출 자료

- [아키텍처](docs/architecture.png)
- [동료평가 설명 가이드](docs/evaluation-guide.md)
- [실제 오류 해결 기록](docs/troubleshooting.md)
- [리소스 추적·정리 체크리스트](docs/cleanup-checklist.md)
- [구성 증빙 및 진행 기록](docs/progress-2026-11-28.md)

리소스를 삭제하면 위 접속 주소는 더 이상 이 서비스의 주소로 사용할 수 없다.
개인키와 인증 정보는 제출하지 않는다. Docker·HTTPS 보너스는 구현하지 않았다.
