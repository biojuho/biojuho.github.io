# biojuho.github.io

쥬라프(JooLife) 통합 포털 및 제휴·사전확인 안내 허브(`joolife-go/`) 저장소입니다.

## 구성
- `index.html`: [생활계산서(17종)](https://biojuho.github.io/life-calculator/) 및 [JooLife 안내 허브(16종)](https://biojuho.github.io/joolife-go/go/) 통합 포털
- `joolife-go/index.html`: `/joolife-go/` 루트 진입 시 UTM 쿼리를 보존해 `/joolife-go/go/`로 이동
- `joolife-go/go/moving/index.html`: `/joolife-go/go/moving/` 레거시 경로 진입 시 UTM 쿼리를 보존해 `/joolife-go/go/moving-compare/`로 이동
- `joolife-go/assets/js/track_v2.js`: 비식별 이벤트·UTM·SubID 어트리뷰션 스크립트

## 자동 검증
PR 및 `main` 푸시 시 `.github/workflows/verify-site.yml`에서 사이트맵 경로·리다이렉트·내부 링크 무결성을 검사합니다.
