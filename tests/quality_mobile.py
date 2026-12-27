#!/usr/bin/env python3
"""Kiểm tra chất lượng giao diện (ưu tiên điện thoại) bằng trình duyệt thật:
  1) Không tràn ngang ở các cỡ màn hình phổ biến, trên MỌI trang công khai
  2) Vùng bấm tối thiểu 44px cho các điều khiển chính
  3) Không giật trang (CLS) khi tải và cuộn
  4) Không lỗi JS, không yêu cầu mạng thất bại (font, ảnh, script)
  5) Font tự lưu (Inter, Playfair Display) thật sự được nạp
  6) (tùy chọn) Kiểm toán truy cập axe-core nếu có AXE_JS=/đường/dẫn/axe.min.js
Chạy:  python3 tests/quality_mobile.py"""
import glob, os, subprocess, sys, time
from playwright.sync_api import sync_playwright

PORT = 8921; BASE = f"http://localhost:{PORT}"
srv = subprocess.Popen([sys.executable, "-m", "http.server", str(PORT)], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL); time.sleep(1)
results = []
def check(name, cond, extra=""):
    results.append((name, bool(cond))); print(("PASS " if cond else "FAIL ") + name + (f"   [{extra}]" if extra and not cond else ""), flush=True)

PAGES = sorted(f for f in glob.glob("*.html") if not f.startswith("google")) + ["index.html"]
PAGES = sorted(set(PAGES))
KEY = ["index.html", "tin-tuc.html", "chien-binh-2026.html", "lich-cong-giao.html", "to-chuc.html", "doan-sinh.html", "thu-vien.html", "dong-gop.html", "thu-quy.html", "404.html"]
TAP = ".btn,.filter-btn,.tabbar a,#main-nav a,.quick-link,.load-more-btn,.view-all,.back-link,.footer-nav a,.footer-contact a,.dir-sidenav a,.mobile-menu-btn,.footer-social a"
CLS_JS = "new Promise(r=>{let v=0;new PerformanceObserver(l=>{for(const e of l.getEntries()) if(!e.hadRecentInput) v+=e.value;}).observe({type:'layout-shift',buffered:true});window.__cls=()=>v;r(true)})"
try:
  with sync_playwright() as p:
    br = p.chromium.launch()
    # 1) tràn ngang trên mọi trang × nhiều cỡ màn hình
    bad = []
    for w in (320, 360, 390, 430, 768, 1024, 1440):
        ctx = br.new_context(viewport={"width": w, "height": 800}, is_mobile=w < 700, has_touch=w < 700); pg = ctx.new_page()
        for u in PAGES:
            pg.goto(f"{BASE}/{u}", wait_until="domcontentloaded"); pg.wait_for_timeout(250)
            ov = pg.evaluate("document.documentElement.scrollWidth - window.innerWidth")
            if ov > 1: bad.append((w, u, ov, pg.evaluate("[...document.querySelectorAll('body *')].filter(e=>e.getBoundingClientRect().right>window.innerWidth+1).slice(0,2).map(e=>e.tagName+'.'+e.className)")))
        ctx.close()
    check(f"không cuộn ngang: {len(PAGES)} trang × 7 cỡ màn hình (320→1440px)", not bad, bad[:4])

    # 2-5) trang chính, giả lập điện thoại 390px
    ctx = br.new_context(viewport={"width": 390, "height": 844}, is_mobile=True, has_touch=True, device_scale_factor=2); pg = ctx.new_page()
    errs, failed = [], []
    pg.on("pageerror", lambda e: errs.append(str(e)))
    pg.on("requestfailed", lambda r: failed.append(r.url))
    pg.on("response", lambda r: failed.append(f"{r.status} {r.url}") if r.status >= 400 else None)
    axe = os.environ.get("AXE_JS"); a11y = {}
    for u in KEY:
        pg.goto(f"{BASE}/{u}", wait_until="load"); pg.evaluate(CLS_JS)
        pg.wait_for_selector("#main-nav a", state="attached", timeout=8000); pg.wait_for_timeout(500)
        h = pg.evaluate("document.documentElement.scrollHeight")
        for y in range(0, h, 500): pg.evaluate(f"window.scrollTo(0,{y})"); pg.wait_for_timeout(80)
        cls = pg.evaluate("window.__cls()")
        check(f"CLS < 0.1: {u}", cls < 0.1, round(cls, 3))
        small = pg.evaluate("""(sel)=>[...document.querySelectorAll(sel)].filter(e=>{const r=e.getBoundingClientRect();const cs=getComputedStyle(e);return r.width>0&&cs.visibility!=='hidden'&&(r.height<43.5||r.width<43.5)&&!e.closest('[hidden]')}).map(e=>(e.className||e.tagName)+':'+Math.round(e.getBoundingClientRect().width)+'x'+Math.round(e.getBoundingClientRect().height)).slice(0,4)""", TAP)
        check(f"vùng bấm ≥ 44px: {u}", not small, small)
        body_px = pg.evaluate("parseFloat(getComputedStyle(document.body).fontSize)")
        check(f"cỡ chữ thân ≥ 16px: {u}", body_px >= 16, body_px)
        if axe:
            pg.add_script_tag(path=axe)
            r = pg.evaluate("axe.run(document,{runOnly:['wcag2a','wcag2aa','wcag21aa']}).then(r=>r.violations.map(v=>({id:v.id,impact:v.impact,n:v.nodes.length,t:v.nodes[0].target.join(' ')})))")
            serious = [v for v in r if v["impact"] in ("serious", "critical")]
            check(f"axe (WCAG 2.1 AA) không lỗi nghiêm trọng: {u}", not serious, serious[:3]); a11y[u] = r
    fonts = pg.evaluate("document.fonts.ready.then(()=>[...document.fonts].filter(f=>f.status==='loaded').map(f=>f.family+':'+f.unicodeRange.slice(0,12)))")
    pg.goto(f"{BASE}/index.html"); pg.wait_for_timeout(1200)
    loaded = pg.evaluate("document.fonts.ready.then(()=>[...new Set([...document.fonts].filter(f=>f.status==='loaded').map(f=>f.family.replace(/\"/g,'')))])")
    check("font tự lưu đã nạp: Inter và Playfair Display", "Inter" in loaded and "Playfair Display" in loaded, loaded)
    ff = pg.evaluate("getComputedStyle(document.body).fontFamily + '|' + getComputedStyle(document.querySelector('h1')).fontFamily")
    check("chữ thân dùng Inter, tiêu đề dùng Playfair", ff.startswith('Inter') and 'Playfair' in ff.split('|')[1], ff)
    check("không lỗi JS ở các trang chính", not errs, errs[:3])
    real_failed = [f for f in failed if "favicon" not in f]
    check("không yêu cầu mạng nào thất bại / 4xx (font, ảnh, script)", not real_failed, real_failed[:4])
    if axe:
        for u, r in a11y.items():
            for v in r: print(f"   axe[{u}] {v['impact']}: {v['id']} ×{v['n']} @ {v['t']}")
    br.close()
finally:
    srv.terminate()
failed_n = [n for n, ok in results if not ok]
print(f"\n{len(results)-len(failed_n)}/{len(results)} kiểm tra đạt"); sys.exit(1 if failed_n else 0)
