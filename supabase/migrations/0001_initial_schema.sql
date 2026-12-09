-- Initial schema for JACOB AI PROSPECTOR – UP MASTER
-- Apply only after configuring Supabase Auth and reviewing the RLS policies.
create extension if not exists pgcrypto;

create table if not exists public.leads (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  company_name text not null,
  segment text,
  city text,
  state text,
  phone_public text,
  instagram_url text,
  website_url text,
  website_status text not null default 'manual_review' check (website_status in ('not_identified','has_website','possibly_outdated','possible_issues','manual_review')),
  lead_status text not null default 'new' check (lead_status in ('new','under_review','qualified','outreach_pending','message_sent','replied','negotiating','hot_opportunity','won','lost')),
  qualification_score integer check (qualification_score between 0 and 100),
  source_name text,
  source_url text,
  notes text,
  last_verified_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists leads_owner_created_idx on public.leads(owner_id, created_at desc);
create index if not exists leads_owner_status_idx on public.leads(owner_id, lead_status);
create index if not exists leads_owner_company_idx on public.leads(owner_id, lower(company_name));

create table if not exists public.activities (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  lead_id uuid not null references public.leads(id) on delete cascade,
  activity_type text not null check (activity_type in ('note','status_change','research','message_draft','message_sent','reply','human_handoff')),
  description text not null,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
create index if not exists activities_owner_lead_idx on public.activities(owner_id, lead_id, created_at desc);

create table if not exists public.outreach_drafts (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  lead_id uuid not null references public.leads(id) on delete cascade,
  channel text not null check (channel in ('whatsapp','instagram','email','other')),
  message_text text not null,
  approval_status text not null default 'pending' check (approval_status in ('pending','approved','rejected','sent')),
  approved_at timestamptz,
  sent_at timestamptz,
  created_at timestamptz not null default now()
);

alter table public.leads enable row level security;
alter table public.activities enable row level security;
alter table public.outreach_drafts enable row level security;

create policy "Users manage own leads" on public.leads for all to authenticated using (auth.uid() = owner_id) with check (auth.uid() = owner_id);
create policy "Users manage own activities" on public.activities for all to authenticated using (auth.uid() = owner_id) with check (auth.uid() = owner_id);
create policy "Users manage own outreach drafts" on public.outreach_drafts for all to authenticated using (auth.uid() = owner_id) with check (auth.uid() = owner_id);
