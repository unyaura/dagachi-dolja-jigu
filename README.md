# 다같이 돌자 지구 (웹 프로토타입)

거인이 지구 한 바퀴를 도는 3D 러너 게임의 브라우저 프로토타입입니다. GitHub Pages로 배포되며, 휴대폰에서 주소를 열고 "홈 화면에 추가"하면 전체 화면 앱처럼 실행됩니다.

## 파일
- `index.html` : 게임 본체 (프로토타입 빌드 결과에 PWA 태그를 넣은 것)
- `manifest.webmanifest`, `icon-192.png`, `icon-512.png` : 홈 화면 설치용 정보와 아이콘
- `sw.js` : 서비스 워커 (온라인이면 항상 최신 버전, 오프라인이면 마지막으로 받은 버전으로 실행)
- `update.sh` : 업데이트 스크립트

## 업데이트 방법
게임은 최신 프로토타입을 복사하는 방식으로 업데이트합니다.
1. 프로젝트의 최신 `prototype/index.html`(game.src.html + world.json 빌드 결과)을 이 폴더의 상위 `prototype/`에 둡니다.
2. `sh update.sh` 를 실행하면 PWA 태그가 들어간 새 `index.html`이 만들어집니다.
3. 커밋하고 푸시하면 1~2분 뒤 Pages에 반영됩니다.
