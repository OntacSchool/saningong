"""
직업훈련 AI 심사평가시스템 프로토타입 — 정적 미리보기 서버
JSP 디렉티브(<%@ %>, <%= %>)를 제거하고 .jsp를 text/html로 서빙합니다.
"""
import http.server, socketserver, os, re, sys, urllib.parse
from socketserver import ThreadingMixIn

BASE = os.path.dirname(os.path.abspath(__file__))
WEBROOT = os.path.join(BASE, "src", "main", "webapp")
PORT = int(sys.argv[1]) if len(sys.argv) > 1 else 8000

JSP_DIRECTIVE = re.compile(rb"<%[@=].*?%>", re.DOTALL)

class Handler(http.server.SimpleHTTPRequestHandler):
    def translate_path(self, path):
        # query string 제거 후 webroot 기준 절대경로 생성
        path = path.split("?", 1)[0].split("#", 1)[0]
        path = urllib.parse.unquote(path)
        # 선행 / 제거
        rel = path.lstrip("/")
        full = os.path.normpath(os.path.join(WEBROOT, rel))
        # 디렉토리 탈출 방지
        if not full.startswith(os.path.normpath(WEBROOT)):
            return os.path.join(WEBROOT, "index.jsp")
        # 디렉토리면 index.jsp 시도
        if os.path.isdir(full):
            idx = os.path.join(full, "index.jsp")
            if os.path.isfile(idx):
                return idx
        return full

    def end_headers(self):
        self.send_header("Cache-Control", "no-store")
        super().end_headers()

    def do_GET(self):
        path = self.translate_path(self.path)
        if not os.path.isfile(path):
            self.send_error(404, "File not found: %s" % self.path)
            return
        with open(path, "rb") as f:
            body = f.read()
        ext = os.path.splitext(path)[1].lower()
        if ext == ".jsp":
            body = JSP_DIRECTIVE.sub(b"", body)
            ctype = "text/html; charset=utf-8"
        elif ext in (".css",):
            ctype = "text/css; charset=utf-8"
        elif ext in (".js",):
            ctype = "application/javascript; charset=utf-8"
        elif ext in (".png", ".jpg", ".gif", ".svg", ".webp"):
            ctype = {"png":"image/png","jpg":"image/jpeg","gif":"image/gif","svg":"image/svg+xml","webp":"image/webp"}[ext[1:]]
        else:
            ctype = "application/octet-stream"
        self.send_response(200)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, fmt, *args):
        sys.stderr.write("[%s] %s\n" % (self.log_date_time_string(), fmt % args))

class ThreadingHTTPServer(ThreadingMixIn, socketserver.TCPServer):
    allow_reuse_address = True
    daemon_threads = True

if __name__ == "__main__":
    os.chdir(WEBROOT)
    with ThreadingHTTPServer(("127.0.0.1", PORT), Handler) as httpd:
        print(f"샘플 프로토타입 서버 기동: http://127.0.0.1:{PORT}/index.jsp")
        print(f"웹루트: {WEBROOT}")
        print("종료: Ctrl+C")
        try:
            httpd.serve_forever()
        except KeyboardInterrupt:
            print("\n서버 종료")
