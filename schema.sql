-- Still & Bloom: chạy toàn bộ tệp này trong Supabase > SQL Editor > New query > Run.
-- Mỗi "tài liệu" (core, tx_YYYY-MM, day_YYYY-MM) là một dòng JSON thuộc về một người dùng.
create table if not exists public.app_docs (
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  doc_id     text not null check (char_length(doc_id) <= 64),
  content    text not null check (char_length(content) <= 900000),
  updated_at timestamptz not null default now(),
  primary key (user_id, doc_id)
);

alter table public.app_docs enable row level security;

create policy "own select" on public.app_docs for select to authenticated using (auth.uid() = user_id);
create policy "own insert" on public.app_docs for insert to authenticated with check (auth.uid() = user_id);
create policy "own update" on public.app_docs for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own delete" on public.app_docs for delete to authenticated using (auth.uid() = user_id);

-- Đồng bộ thời gian thực giữa các thiết bị
alter publication supabase_realtime add table public.app_docs;
