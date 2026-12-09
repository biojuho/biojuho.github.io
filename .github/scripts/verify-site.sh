#!/bin/bash
# 루트 사이트 경로·사이트맵·광고 랜딩 noindex를 bash로 검사한다. 파이썬을 쓰지 않는다.
set -euo pipefail
cd "$(dirname "$0")/../.."

required=(
  index.html
  robots.txt
  ads.txt
  sitemap.xml
  sitemap-root.xml
  assets/root.css
  privacy/index.html
  contact/index.html
  terms/index.html
  joolife-go/index.html
  joolife-go/go/index.html
  joolife-go/go/moving/index.html
  joolife-go/sitemap.xml
  joolife-go/privacy/index.html
)
for p in "${required[@]}"; do
  [ -f "$p" ] || { echo "Missing required file: $p" >&2; exit 1; }
done

robots=$(cat robots.txt)
grep -q 'Allow: /' <<<"$robots"
grep -q 'Sitemap: https://biojuho.github.io/sitemap.xml' <<<"$robots"
if grep -q 'joolife-go/sitemap.xml' <<<"$robots"; then
  echo "robots.txt must not list the joolife-go sitemap" >&2
  exit 1
fi
if grep -q 'Disallow: /' <<<"$robots"; then
  echo "robots.txt must not disallow the whole site" >&2
  exit 1
fi

ads_line='google.com, pub-7880835689092175, DIRECT, f08c47fec0942fa0'
grep -qx "$ads_line" ads.txt

adsense='https://pagead2.googlesyndication.com/pagead/js/adsbygoogle.js?client=ca-pub-7880835689092175'
grep -q "$adsense" index.html
if grep -q 'joolife-go' index.html; then
  echo "root index must not link or name joolife-go navigation targets" >&2
  exit 1
fi
grep -q 'rel="canonical" href="https://biojuho.github.io/"' index.html
grep -q 'property="og:title"' index.html
grep -q '"@type": "Organization"' index.html
grep -q '쥬라프' index.html

if grep -q 'joolife-go' sitemap.xml; then
  echo "root sitemap index must not include joolife-go" >&2
  exit 1
fi
grep -q 'https://biojuho.github.io/sitemap-root.xml' sitemap.xml
grep -q 'https://biojuho.github.io/life-calculator/sitemap.xml' sitemap.xml

if grep -q 'joolife-go/go/' joolife-go/sitemap.xml; then
  echo "joolife-go sitemap must not list ad landing URLs" >&2
  exit 1
fi

while IFS= read -r url; do
  [ -n "$url" ] || continue
  rel=${url#https://biojuho.github.io/}
  rel=${rel%/}
  if [ -z "$rel" ]; then
    target=index.html
  else
    target=$rel/index.html
  fi
  [ -f "$target" ] || { echo "Sitemap target missing: $target ($url)" >&2; exit 1; }
done < <(sed -n 's/.*<loc>\(.*\)<\/loc>.*/\1/p' sitemap-root.xml)

ad_pages=(
  joolife-go/go/index.html
  joolife-go/go/rehab-region/index.html
  joolife-go/go/rehab-diagnosis/index.html
  joolife-go/go/sanjae/index.html
  joolife-go/go/curtain/index.html
  joolife-go/go/autolease/index.html
  joolife-go/go/internet/index.html
  joolife-go/go/wematch/index.html
  joolife-go/go/modoo/index.html
  joolife-go/go/isabang/index.html
  joolife-go/go/moving-compare/index.html
  joolife-go/go/garage/index.html
  joolife-go/go/shoppingmate/index.html
  joolife-go/go/hackers/index.html
  joolife-go/go/math/index.html
  joolife-go/go/science/index.html
  joolife-go/go/pass/index.html
  joolife-go/go/mimac-event/index.html
)
[ "${#ad_pages[@]}" -eq 18 ]
for f in "${ad_pages[@]}"; do
  [ -f "$f" ] || { echo "Missing ad landing: $f" >&2; exit 1; }
  grep -qi '<meta name="robots" content="noindex,follow">' "$f" || { echo "Missing noindex: $f" >&2; exit 1; }
  grep -q '<title>광고 |' "$f" || { echo "Unexpected title: $f" >&2; exit 1; }
done

hub=$(cat joolife-go/go/index.html)
while IFS= read -r href; do
  rel=${href#/}
  rel=${rel%/}
  if [ -f "$rel" ] || [ -f "$rel/index.html" ]; then
    continue
  fi
  echo "Broken internal link: $href" >&2
  exit 1
done < <(grep -oE 'href="(/joolife-go/[^"#?]+)"' <<<"$hub" | sed -E 's/^href="//; s/"$//')

grep -q 'https://adssettings.google.com/' privacy/index.html
grep -q '광고 쿠키' privacy/index.html
grep -q 'rel="canonical" href="https://biojuho.github.io/privacy/"' joolife-go/privacy/index.html
grep -q 'noindex' joolife-go/privacy/index.html

echo "All routes, sitemaps, and internal links verified."
