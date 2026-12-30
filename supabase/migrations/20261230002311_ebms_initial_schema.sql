create extension if not exists pgcrypto;
create table if not exists public.stores (
 id uuid primary key default gen_random_uuid(),
 owner_id uuid not null references auth.users(id) on delete cascade,
 platform text not null check(platform in ('shopify','woocommerce')),
 name text not null, shop_domain text, external_store_id text,
 sync_status text not null default 'pending',
 created_at timestamptz not null default now(),
 unique(owner_id,platform,shop_domain)
);
create table if not exists public.store_credentials (
 store_id uuid primary key references public.stores(id) on delete cascade,
 owner_id uuid not null references auth.users(id) on delete cascade,
 encrypted_access_token text not null,
 created_at timestamptz not null default now()
);
create table if not exists public.products (
 id uuid primary key default gen_random_uuid(), store_id uuid not null references public.stores(id) on delete cascade,
 external_id text not null, sku text, name text not null, stock_on_hand numeric not null default 0,
 reorder_point numeric not null default 0, unit_price numeric(14,2) not null default 0, currency text not null default 'USD',
 updated_at timestamptz not null default now(), unique(store_id,external_id)
);
create table if not exists public.orders (
 id uuid primary key default gen_random_uuid(), store_id uuid not null references public.stores(id) on delete cascade,
 external_id text not null, customer_name text, status text not null, currency text not null default 'USD',
 total_amount numeric(14,2) not null default 0, created_at timestamptz not null default now(),
 updated_at timestamptz not null default now(), unique(store_id,external_id)
);
create table if not exists public.expenses (
 id uuid primary key default gen_random_uuid(), owner_id uuid not null references auth.users(id) on delete cascade,
 store_id uuid references public.stores(id) on delete set null, category text not null, description text,
 amount numeric(14,2) not null check(amount>=0), currency text not null default 'USD', incurred_on date not null default current_date
);
create table if not exists public.tasks (
 id uuid primary key default gen_random_uuid(), owner_id uuid not null references auth.users(id) on delete cascade,
 store_id uuid references public.stores(id) on delete cascade, title text not null, assignee text,
 due_at date, priority text not null default 'medium', status text not null default 'open',
 created_at timestamptz not null default now()
);
create table if not exists public.webhook_events (
 id uuid primary key default gen_random_uuid(), store_id uuid references public.stores(id) on delete cascade,
 provider text not null, external_event_id text, topic text, payload jsonb not null,
 processing_status text not null default 'received', received_at timestamptz not null default now(),
 unique(provider,external_event_id)
);
alter table public.stores enable row level security;
alter table public.store_credentials enable row level security;
alter table public.products enable row level security;
alter table public.orders enable row level security;
alter table public.expenses enable row level security;
alter table public.tasks enable row level security;
alter table public.webhook_events enable row level security;
create policy "stores_owner_all" on public.stores for all using(owner_id=auth.uid()) with check(owner_id=auth.uid());
create policy "credentials_owner_select" on public.store_credentials for select using(owner_id=auth.uid());
create policy "products_owner_all" on public.products for all using(exists(select 1 from public.stores s where s.id=store_id and s.owner_id=auth.uid())) with check(exists(select 1 from public.stores s where s.id=store_id and s.owner_id=auth.uid()));
create policy "orders_owner_all" on public.orders for all using(exists(select 1 from public.stores s where s.id=store_id and s.owner_id=auth.uid())) with check(exists(select 1 from public.stores s where s.id=store_id and s.owner_id=auth.uid()));
create policy "expenses_owner_all" on public.expenses for all using(owner_id=auth.uid()) with check(owner_id=auth.uid());
create policy "tasks_owner_all" on public.tasks for all using(owner_id=auth.uid()) with check(owner_id=auth.uid());
create policy "webhook_events_owner_select" on public.webhook_events for select using(exists(select 1 from public.stores s where s.id=store_id and s.owner_id=auth.uid()));

-- Operational indexes for store-scoped dashboards and webhook ingestion.
create index if not exists stores_owner_created_idx on public.stores(owner_id, created_at desc);
create index if not exists products_store_updated_idx on public.products(store_id, updated_at desc);
create index if not exists orders_store_created_idx on public.orders(store_id, created_at desc);
create index if not exists webhook_events_status_received_idx on public.webhook_events(processing_status, received_at);
create index if not exists webhook_events_store_received_idx on public.webhook_events(store_id, received_at desc);