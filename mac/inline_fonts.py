#!/usr/bin/env python3
"""Bettet die Google-Schriften in index.html ein, damit die Mac-App offline läuft.
Aufruf: inline_fonts.py <eingabe.html> <ausgabe.html>
Klappt der Download nicht, wird die Datei unverändert kopiert (dann greifen Systemschriften)."""
import base64, re, sys, urllib.request

src, dst = sys.argv[1], sys.argv[2]
html = open(src, encoding="utf-8").read()
UA = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Safari/605.1.15"

def get(url):
    req = urllib.request.Request(url, headers={"User-Agent": UA})
    with urllib.request.urlopen(req, timeout=30) as r:
        return r.read()

try:
    links = re.findall(r'<link rel="stylesheet" href="(https://fonts\.googleapis\.com/[^"]+)">', html)
    for href in links:
        css = get(href.replace("&amp;", "&")).decode("utf-8")
        for url in sorted(set(re.findall(r"url\((https://fonts\.gstatic\.com/[^)]+)\)", css))):
            data = base64.b64encode(get(url)).decode("ascii")
            mime = "font/woff2" if url.endswith(".woff2") else "font/ttf"
            css = css.replace(url, f"data:{mime};base64,{data}")
        html = html.replace(f'<link rel="stylesheet" href="{href}">', f"<style>\n{css}</style>")
    html = html.replace('<link rel="preconnect" href="https://fonts.googleapis.com">\n', "")
    print(f"Schriften eingebettet: {len(links)} Stylesheet(s)")
except Exception as e:  # offline-Build: lieber ohne Schriften als gar nicht
    print(f"Warnung: Schriften nicht eingebettet ({e})", file=sys.stderr)

open(dst, "w", encoding="utf-8").write(html)
