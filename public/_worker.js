export default {
  async fetch(request, env) {
    const path = new URL(request.url).pathname;
    if (path === "/login" || path === "/login/") {
      return new Response(null, {
        status: 302,
        headers: {
          "Location": "https://alunos.beatrizjardim.com.br/login",
          "Cache-Control": "no-store",
          "Referrer-Policy": "strict-origin-when-cross-origin",
          "X-Content-Type-Options": "nosniff"
        }
      });
    }
    return env.ASSETS.fetch(request);
  }
};
