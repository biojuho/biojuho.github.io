# biojuho.github.io

쥬라프(개인사업자 266-31-02086)가 운영하는 생활계산서의 루트 사이트입니다. 계산기 본문은 [생활계산서](https://biojuho.github.io/life-calculator/)에 있습니다.

## 구성
- `index.html`: 사이트 소개와 계산기 허브. 소개·연락처·개인정보처리방침·이용약관·광고/제휴 안내·계산 기준으로 이어집니다.
- `privacy/`, `contact/`, `terms/`: 루트에서 관리하는 개인정보처리방침, 연락처, 이용약관. JooLife 개인정보 주소는 이 방침으로 이동합니다.
- `sitemap.xml`: 사이트맵 인덱스. `sitemap-root.xml`과 생활계산서 사이트맵을 가리키고, `robots.txt`가 이 인덱스를 선언합니다.
- `joolife-go/go/`: 제휴·사전확인 안내. 주소는 유지하고 검색 색인에서는 제외합니다(`noindex`). 루트 메뉴와 사이트맵에는 넣지 않습니다.
- `joolife-go/assets/js/track_v2.js`: 비식별 이벤트·UTM·SubID 어트리뷰션 스크립트

## 자동 검증
PR 및 `main` 푸시 시 `.github/workflows/verify-site.yml`이 `.github/scripts/verify-site.sh`로 사이트맵 경로, 광고 랜딩 `noindex`, 내부 링크를 검사합니다.
