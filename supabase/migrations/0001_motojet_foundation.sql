-- MOTOJET schema foundation v1
-- Supabase PostgreSQL. Apply only after review in a non-production project.
create extension if not exists pgcrypto;

create table if not exists public.technical_sources (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  publisher text,
  source_type text not null check (source_type in ('manufacturer','technical_secondary','reproducible_test','reported_experience','hypothesis')),
  url text,
  document_version text,
  published_at date,
  reviewed_at timestamptz,
  reviewer_notes text,
  created_at timestamptz not null default now()
);

create table if not exists public.engines (
  id uuid primary key default gen_random_uuid(),
  manufacturer text not null,
  model text not null,
  engine_cycle text not null check (engine_cycle in ('2T','4T')),
  displacement_cc numeric(7,2),
  variant text,
  production_year_from integer,
  production_year_to integer,
  notes text,
  created_at timestamptz not null default now()
);

create table if not exists public.carburetors (
  id uuid primary key default gen_random_uuid(),
  manufacturer text not null,
  family text,
  model text not null,
  bore_mm numeric(5,2),
  carburetor_type text,
  notes text,
  created_at timestamptz not null default now()
);

create table if not exists public.components (
  id uuid primary key default gen_random_uuid(),
  category text not null,
  manufacturer text,
  model text not null,
  specification jsonb not null default '{}'::jsonb,
  notes text,
  created_at timestamptz not null default now()
);

create table if not exists public.technical_data (
  id uuid primary key default gen_random_uuid(),
  subject_type text not null,
  subject_id uuid,
  data_key text not null,
  value jsonb not null,
  unit text,
  applicability jsonb not null default '{}'::jsonb,
  source_id uuid references public.technical_sources(id),
  source_locator text,
  evidence_status text not null check (evidence_status in ('manufacturer','technical_secondary','reproducible_test','reported_experience','hypothesis')),
  reviewed_at timestamptz,
  is_current boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.motorcycle_configurations (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  display_name text not null,
  engine_id uuid references public.engines(id),
  carburetor_id uuid references public.carburetors(id),
  engine_cycle text not null check (engine_cycle in ('2T','4T')),
  displacement_cc numeric(7,2),
  is_modified boolean not null default false,
  configuration jsonb not null default '{}'::jsonb,
  schema_version integer not null default 1,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.test_sessions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  configuration_id uuid not null references public.motorcycle_configurations(id) on delete cascade,
  tested_at timestamptz not null default now(),
  conditions jsonb not null default '{}'::jsonb,
  symptoms jsonb not null default '[]'::jsonb,
  measurements jsonb not null default '[]'::jsonb,
  changes_made jsonb not null default '[]'::jsonb,
  observed_result text,
  notes text
);

create table if not exists public.diagnostic_results (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  configuration_id uuid not null references public.motorcycle_configurations(id) on delete cascade,
  test_session_id uuid references public.test_sessions(id) on delete set null,
  status text not null check (status in ('supported','incomplete','unsupported','safety_block')),
  diagnosis text not null check (diagnosis in ('rich','lean','plausible_normal','other_fault_possible','inconclusive')),
  confidence text not null check (confidence in ('high','medium','low','inconclusive')),
  confidence_reasons jsonb not null default '[]'::jsonb,
  findings jsonb not null default '[]'::jsonb,
  recommendations jsonb not null default '[]'::jsonb,
  warnings jsonb not null default '[]'::jsonb,
  source_ids uuid[] not null default '{}',
  engine_version text not null,
  knowledge_version text not null,
  prompt_version text,
  created_at timestamptz not null default now()
);

create table if not exists public.media_evidence (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  configuration_id uuid not null references public.motorcycle_configurations(id) on delete cascade,
  storage_path text not null,
  media_type text not null,
  analysis jsonb,
  created_at timestamptz not null default now()
);

alter table public.motorcycle_configurations enable row level security;
alter table public.test_sessions enable row level security;
alter table public.diagnostic_results enable row level security;
alter table public.media_evidence enable row level security;

create policy "users manage own configurations" on public.motorcycle_configurations
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "users manage own test sessions" on public.test_sessions
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "users read own diagnostic results" on public.diagnostic_results
  for select using (auth.uid() = user_id);
create policy "users read own media evidence" on public.media_evidence
  for select using (auth.uid() = user_id);

-- Catalog tables are intentionally not public-write. Add read policies only after
-- deciding whether the catalog is public, authenticated-only, or subscription-gated.
-- Storage bucket should be private; enforce ownership in storage.objects policies.
