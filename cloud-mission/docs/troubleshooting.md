# 트러블슈팅: SSH 최초 접속 실패

## 증상

2026-11-28 22:57 KST, 외부 GET /health는 200 / OK였으나 SSH는 `Host key verification failed.`로 종료됐다.
[실패 로그](evidence/verification-20261128-225732.txt)

## 가설

서버 키가 아직 known_hosts에 등록되지 않았고, 검증 스크립트의 `StrictHostKeyChecking=ask`와 비대화형 실행 방식 때문에 최초 신뢰 확인을 완료하지 못했을 가능성을 세웠다. 이 메시지만으로 SSH 포트 차단이나 인증키 오류라고 판단하지 않았다.

## 검증

스크립트가 `StrictHostKeyChecking=ask` 및 프로젝트 전용 known_hosts를 사용함을 확인했다. HTTP 성공만으로 SSH 성공을 추정하지 않고 SSH 오류 문구를 별도로 확인했다.

## 조치

최초 접속하는 키는 등록하고 기존 키가 달라지면 거부하는 `StrictHostKeyChecking=accept-new`로 바꿨다. 개인키는 권한 600으로 보관한다. 보안 그룹을 전체 공개하거나 서버의 권한을 확대하지 않았다.

## 결과

22:58 KST 재실행에서 신규 ED25519 서버 키 등록과 SSH 접속이 성공했다. 서버 hostname, cloud-init done, nginx active, localhost 200, 외부 인터넷 HTTP/2 200을 확인했다.
[성공 로그](evidence/verification-20261128-225846.txt)

## 재발 방지

- 최초 접속과 재접속을 구분하고 known_hosts를 유지한다.
- 기존 서버 키 변경 시 무조건 삭제하거나 검증을 끄지 않고 재생성 여부와 키 지문을 확인한다.
- accept-new는 최초 서버 신원을 독립적으로 보증하는 방식은 아니므로, 신원 검증이 필요한 환경에서는 별도 경로로 지문을 대조한다.
- 시간·명령·응답을 함께 기록하고 SSH 소스 /32 제한을 유지한다.

## 도구 실행 제한과 서버 장애 구분

자동 실행 환경의 `Operation not permitted`, 브라우저의 `ERR_BLOCKED_BY_CLIENT`는 서버 응답 증거가 아니었다. 사용자 터미널에서 동일 대상에 검증을 실행했고 위 로그로 성공을 확인했다.
