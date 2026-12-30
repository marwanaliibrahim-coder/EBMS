# EBMS — E-commerce Business Management System

EBMS is an e-commerce business control center for orders, products and stock, finance, team tasks, automation, and store integrations.

## Current build status

- `index.html` is the recovered EBMS MVP interface.
- Supabase project **EBMS** is active in the Frankfurt region (`eu-central-1`).
- The initial database migration is recorded in Supabase as `20261230002311` (`ebms_initial_schema`).
- `supabase/migrations/` keeps the SQL migration under version control.
- This is a deployable static MVP baseline, **not yet a production-connected application**. The existing interface still uses browser-local demo data; authentication, tenant-aware live data access, and commerce integrations remain to be implemented.

## Deploy to Vercel

Import this GitHub repository into Vercel. It is a static site:
- Framework preset: Other
- Build command: leave empty
- Output directory: `.`
- Install command: leave empty

The `vercel.json` file provides SPA fallback routing.

## Production roadmap

1. Add Supabase Auth and replace browser-local data with database-backed, owner-scoped operations.
2. Implement server-side Shopify OAuth and WooCommerce authorization.
3. Store integration secrets securely on the server; never expose service-role keys or commerce secrets in browser code.
4. Verify webhooks, make event processing idempotent, and add retries/reconciliation.
5. Add tests, audit logs, monitoring, backup and recovery procedures.

## Public configuration

Supabase project URL: `https://zixhgonbsenlhwrgpcsv.supabase.co`

The Supabase publishable key is intended for browser use only alongside correctly enforced Row Level Security. Do not commit service-role keys or private provider credentials.
