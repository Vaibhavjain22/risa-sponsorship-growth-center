-- RISA Labs Challenge B: Sponsorship Growth Command Center
-- Supabase Postgres Schema (Optional Cloud Persistence Layer)

create table if not exists public.sponsor_deals_overrides (
  opportunity_id text primary key,
  opportunity_name text not null,
  brand_id text not null,
  brand_name text not null,
  industry text,
  sponsor_campaign_id text,
  originating_campaign_name text,
  owner_name text not null,
  support_type text check (support_type in ('cash', 'in_kind')) default 'cash',
  stage text check (stage in ('prospecting','contacted','proposal_sent','negotiating','partner_confirmed','lost','withdrawn')) not null,
  proposed_value_inr integer not null default 0,
  confirmed_value_inr integer not null default 0,
  effective_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.growth_tasks (
  task_id text primary key,
  title text not null,
  owner_name text not null,
  campaign_id text,
  priority text check (priority in ('P0','P1','P2')) default 'P1',
  status text check (status in ('To Do','In Progress','Done')) default 'To Do',
  due_date date not null,
  expected_cash_impact_inr integer default 0,
  source text default 'Manual',
  notes text,
  created_at timestamptz not null default now()
);

-- Enable Row Level Security (configure policies for production auth)
alter table public.sponsor_deals_overrides enable row level security;
alter table public.growth_tasks enable row level security;
create policy "Allow anon read/write demo" on public.sponsor_deals_overrides for all using (true) with check (true);
create policy "Allow anon read/write tasks" on public.growth_tasks for all using (true) with check (true);
