// 현재 페이지 URL 표시 (정적 JS 예시)
document.addEventListener("DOMContentLoaded", () => {
  const el = document.getElementById("url");
  if (el) el.textContent = "🔗 " + window.location.href;
});
