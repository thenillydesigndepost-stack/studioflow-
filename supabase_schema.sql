-- STUDIOFLOW | Base inicial multiusuário para Supabase
-- Execute no SQL Editor do seu projeto Supabase.
-- Cada conta só pode ler e alterar sua própria linha em studio_data.

create table if not exists public.studio_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.studio_data enable row level security;

-- Remove políticas antigas com os mesmos nomes, se existirem.
drop policy if exists "Cada usuário lê seus próprios dados" on public.studio_data;
drop policy if exists "Cada usuário cria seus próprios dados" on public.studio_data;
drop policy if exists "Cada usuário atualiza seus próprios dados" on public.studio_data;
drop policy if exists "Cada usuário exclui seus próprios dados" on public.studio_data;

create policy "Cada usuário lê seus próprios dados"
on public.studio_data for select
to authenticated
using (auth.uid() = user_id);

create policy "Cada usuário cria seus próprios dados"
on public.studio_data for insert
to authenticated
with check (auth.uid() = user_id);

create policy "Cada usuário atualiza seus próprios dados"
on public.studio_data for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

create policy "Cada usuário exclui seus próprios dados"
on public.studio_data for delete
to authenticated
using (auth.uid() = user_id);

grant select, insert, update, delete on public.studio_data to authenticated;
revoke all on public.studio_data from anon;

-- IMPORTANTE:
-- Nunca coloque a chave service_role no navegador.
-- Use somente a chave publishable/anon no frontend, junto com RLS.
-- Painel administrativo e funções de cobrança precisam de autorização
-- própria no servidor/banco; não confie em esconder botões na interface.
