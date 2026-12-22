-- ═══════════════════════════════════════════════════════════════════
-- RESCENE 1000 DAYS · 공식 팬 박물관 v5 — 누적 방문자 카운터
-- 대상 프로젝트: ivfrdmxflxsgaagwsfyo (기존 museum_guestbook 테이블은 건드리지 않음)
-- Supabase 대시보드 → SQL Editor 에서 1회 실행하면 됩니다.
-- 테이블/RPC가 없어도 v5 인트로는 로컬 카운터로 안전하게 표시됩니다.
-- ═══════════════════════════════════════════════════════════════════

-- 1) 단일 행 카운터 테이블
create table if not exists public.museum_visits (
  id         smallint primary key default 1 check (id = 1),
  count      bigint   not null default 0,
  updated_at timestamptz not null default now()
);

insert into public.museum_visits (id, count)
values (1, 0)
on conflict (id) do nothing;

-- 2) RLS: anon 은 읽기만, 쓰기는 아래 SECURITY DEFINER 함수로만
alter table public.museum_visits enable row level security;

drop policy if exists "museum_visits_read" on public.museum_visits;
create policy "museum_visits_read"
  on public.museum_visits
  for select
  to anon, authenticated
  using (true);

-- 3) 원자적 +1 함수 (anon 호출 허용)
create or replace function public.museum_visit_increment()
returns bigint
language sql
security definer
set search_path = public
as $$
  update public.museum_visits
     set count = count + 1,
         updated_at = now()
   where id = 1
  returning count;
$$;

revoke all on function public.museum_visit_increment() from public;
grant execute on function public.museum_visit_increment() to anon, authenticated;

-- 4) (선택) Realtime 으로 접속 중인 사람 수까지 DB로 보고 싶을 때는
--    기존 Presence(Broadcast/Realtime WebSocket)만으로 이미 동작하므로 추가 작업이 필요 없습니다.
