# EBMS — E-commerce Business Management System

EBMS is a business control center for e-commerce operations: orders, products and stock, finance, team tasks, and store integrations.

## Current implementation

- Static web application in `index.html`, suitable for Vercel hosting.
- Supabase Auth email/password sign-in and account creation.
- Supabase-backed stores, orders, products, expenses, and tasks.
- Database access is scoped through Supabase Row Level Security policies.
- Initial database schema is tracked in `supabase/migrations/20261230002311_ebms_initial_schema.sql`.

## Supabase project

- Project: `EBMS`
- Region: `eu-central-1`
- Project URL: `https://zixhgonbsenlhwrgpcsv.supabase.co`
- Browser uses the Supabase publishable key. Never put a service-role key or commerce-provider secret in client-side code.

## Deploy to Vercel

Import `marwanaliibrahim-coder/EBMS` into Vercel and use:
- Framework preset: Other
- Build command: none
- Output directory: `.`
- Install command: none

The repository includes `vercel.json` for fallback routing.

## Not yet production-complete

- Shopify OAuth and webhook ingestion are not implemented.
- WooCommerce authorization, webhook verification, retries, and reconciliation are not implemented.
- The current UI is an MVP; several entry flows use browser prompts and need a validated form-based UX.
- Before commercial launch, add automated tests, audit logs, monitoring, backups, rate limits, and a security review.
