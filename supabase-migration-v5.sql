-- =============================================================================
-- Migration v5 : Table keepalive pour le ping anti-pause (Free Tier)
-- =============================================================================
-- Exécuter dans SQL Editor — une seule instruction.
-- =============================================================================
-- Doc : docs/SUPABASE_KEEPALIVE_FIX.md
-- Permet à api/ping.js d'exécuter une vraie requête PostgREST (activité DB)
-- au lieu d'un simple health check GoTrue qui ne compte pas comme activité.
-- =============================================================================

CREATE TABLE IF NOT EXISTS public.keepalive (
  id serial primary key,
  created_at timestamptz default now()
);

INSERT INTO public.keepalive DEFAULT VALUES;

ALTER TABLE public.keepalive ENABLE ROW LEVEL SECURITY;

CREATE POLICY allow_anon_select
ON public.keepalive
FOR SELECT
TO anon
USING (true);
