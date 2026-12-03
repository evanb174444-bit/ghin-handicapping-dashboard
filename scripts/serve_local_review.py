from http.server import BaseHTTPRequestHandler,HTTPServer
from pathlib import Path
from urllib.parse import urlsplit
import re,shutil,hashlib,mimetypes
page=Path(__file__).resolve().parents[1]/'Handicapping and GHIN Dashboard.html';raw=page.read_text();d=Path('/tmp/usga-unified-review');d.mkdir(exist_ok=True)
m=next(m for m in re.finditer(r'<script\b([^>]*)>([\s\S]*?)</script>',raw) if not m[1].strip())
(d/'review-code.js').write_text(m[2]);(d/'review.html').write_text(raw[:m.start()]+'<script src="/review-code.js"></script>'+raw[m.end():]);assert hashlib.sha256((d/'review-code.js').read_text().encode()).digest()==hashlib.sha256(m[2].encode()).digest()
class Handler(BaseHTTPRequestHandler):
 def do_GET(self):
  name=urlsplit(self.path).path.strip('/') or 'review.html'
  if name=='favicon.ico':self.send_response(204);self.end_headers();return
  if name in ('review.html','review-code.js'):f=d/name
  elif name=='data/processed/membership_intersections.js':f=page.parent/name
  elif name.startswith('gc-dashboard-summary/'):
   base=(page.parent/'gc-dashboard-summary').resolve();f=(page.parent/name).resolve()
   if base not in f.parents or f.suffix not in ('.html','.json','.css','.js','.svg','.png','.jpg','.woff2') or any(part in ('raw','private') for part in f.relative_to(base).parts):self.send_error(404);return
  else:self.send_error(404);return
  if not f.is_file():self.send_error(404);return
  self.send_response(200);self.send_header('Content-Type',(mimetypes.guess_type(str(f))[0] or 'application/octet-stream')+'; charset=utf-8');self.send_header('Content-Length',str(f.stat().st_size));self.send_header('Cache-Control','no-store');self.end_headers()
  with f.open('rb') as src:shutil.copyfileobj(src,self.wfile)
 def log_message(self,*args):pass
print('Browser review preview: identical dashboard code served externally on localhost:8767',flush=True)
HTTPServer(('127.0.0.1',8767),Handler).serve_forever()
