# 💜 RESCENE 1000 DAYS · 온라인 팬 박물관

리센느 데뷔 1000일 기념 비공식 팬메이드 3D 박물관 (비영리).

- 온라인: https://rescene-museum.rescenephoto.workers.dev/ (Cloudflare Workers, main 브랜치 자동 배포)
- 구성: 로비 + 1관 아카이브 · 2관 시네마 · 3관 블룸가든 + **4관 OFFICIAL PHOTO ARCHIVE** (공식 사진 197장 — `assets/gallery/`, `gallery_manifest.json`)
- 실시간 함께 관람: Supabase Realtime(Presence·Broadcast) 기반 동접자 수 · 다른 리마인 토끼 아바타 · 닉네임 변경
- 단일 HTML + 정적 WebP 에셋(`assets/gallery/*.webp` 모달용 1400px, `assets/gallery/thumb/*.webp` 3D 액자용 384px 지연 로딩). 배경음악 'First Light Particles' — Yoiyami (CC0 1.0, OpenGameArt.org)
- 4관 공식 사진 출처: RESCENE 공식 X(@RESCENEofficial) · 멤버 X(@RESCENE_twt) · 〈안녕하세요원이입니다잘부탁드립니다〉 공식 커뮤니티. **v6.2부터 모든 사진은 멤버 이름 표기 없이 공식 출처와 날짜만 표기**하며, 사진별 원본 URL·출처는 `gallery_manifest.json`에 기록. 필터도 출처 기준(전체 / @RESCENEofficial / @RESCENE_twt / 안원잘부).
- 앨범 커버·포스터·공식 사진·MV의 권리는 각 권리자(THE MUZE ENTERTAINMENT · 쿠팡플레이 · RESCENE)에게 있으며, 권리자 요청 시 해당 자료를 삭제합니다.
