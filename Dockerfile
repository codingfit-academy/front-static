# ─────────────────────────────────────────────────────────────
# templates/front-static/Dockerfile
# 정적 HTML 사이트 — 빌드 단계 없이 nginx 로 그대로 서빙
#   (Node/lockfile 불필요 — public/ 안의 HTML/CSS/JS/이미지를 그대로 배포)
# ─────────────────────────────────────────────────────────────
FROM nginx:1.27-alpine

# nginx 설정 (port 3000)
COPY nginx.conf /etc/nginx/conf.d/default.conf

# 정적 파일 복사 (public/ 이 사이트 루트)
COPY public/ /usr/share/nginx/html/

EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=10s --start-period=10s --retries=3 \
    CMD wget -qO- http://localhost:3000 || exit 1

CMD ["nginx", "-g", "daemon off;"]
