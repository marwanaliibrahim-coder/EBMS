-- Restrict third-party credentials to trusted server-side access only.
-- The WooCommerce Edge Function verifies the signed-in owner before using service-role access.
drop policy if exists credentials_owner_select on public.store_credentials;
