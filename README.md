# front-static — 정적 HTML 사이트 템플릿

빌드 과정 없이 순수 HTML/CSS/JS 를 그대로 배포하는 가장 단순한 템플릿입니다.
Next.js / React 같은 빌드가 필요 없는 정적 페이지에 사용하세요.

## 사용법

1. `public/` 폴더에 파일을 넣습니다.
   - `public/index.html` → `https://<프로젝트>.codingfit.kr/`
   - `public/about.html` → `https://<프로젝트>.codingfit.kr/about.html`
   - CSS/JS/이미지 등 모든 정적 자산도 `public/` 안에.
2. `main` 브랜치에 push → GitHub Actions 가 nginx 이미지를 빌드/푸시.
3. 선생님이 어드민 콘솔에서 **Deploy** 를 누르면 서버에 반영됩니다.

## 특징

- **빌드/lockfile 불필요** — `npm ci` 없음. HTML 파일만 있으면 됩니다.
- **DB/백엔드 없음** — 프론트(정적)만 배포됩니다 (`api_type=none`).
- nginx 가 포트 3000 에서 서빙합니다 (`nginx.conf`).

## Repository Variables (Settings → Secrets and variables → Variables)

- `STUDENT_NAME` = 프로젝트 이름 (서브도메인 prefix) — **반드시 설정** (어드민이 자동 설정).
