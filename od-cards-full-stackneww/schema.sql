-- Supabase schema for OD Cards auctions
-- create extension if not exists "pgcrypto";
create table if not exists public.auctions(
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text,
  image_url text,
  start_price numeric not null,
  min_increment numeric not null default 1,
  current_price numeric,
  end_time timestamptz not null,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);
create table if not exists public.bids(
  id uuid primary key default gen_random_uuid(),
  auction_id uuid references public.auctions(id) on delete cascade,
  bidder_name text not null,
  bidder_email text not null,
  amount numeric not null,
  created_at timestamptz not null default now()
);
alter table public.auctions enable row level security;
alter table public.bids enable row level security;
drop policy if exists "read auctions" on public.auctions;
create policy "read auctions" on public.auctions for select using (true);
drop policy if exists "read bids" on public.bids;
create policy "read bids" on public.bids for select using (true);
