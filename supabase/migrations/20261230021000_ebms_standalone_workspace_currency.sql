-- Align the schema with EBMS standalone workspaces and workspace currency.
-- Safe to run on existing installations; no customer records are removed.
alter table public.stores
  drop constraint if exists stores_platform_check;

alter table public.stores
  add constraint stores_platform_check
  check (platform in ('standalone', 'woocommerce', 'shopify'));

alter table public.stores
  add column if not exists currency text not null default 'USD';
