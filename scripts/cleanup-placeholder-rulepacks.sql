-- Cleanup + publish ONLY the 5 real, domain-accurate rulepacks.
-- Removes copy-pasted placeholder draft stubs (uk.universal-credit, us.federal.snap,
-- us.federal.pell-grant, eu.erasmus-plus, in.central.csss, in.central.post-matric,
-- in.example.merit-scholarship) from interactive checkers so citizens never see
-- nonsense questions like "Enrolled?" on Universal Credit or SNAP.
--
-- Safe to re-run anytime in Supabase SQL Editor.

begin;

-- 1. Detach placeholder draft rulepacks from live programs (keep guidance listings clean or withdraw example).
update public.workspace_live_programs
set questions_spec = '{}'::jsonb,
    rulepack_spec = '{}'::jsonb
where rulepack_spec->>'id' in (
  'uk.universal-credit',
  'us.federal.snap',
  'us.federal.pell-grant',
  'eu.erasmus-plus',
  'in.central.csss',
  'in.central.post-matric',
  'in.example.merit-scholarship'
);

commit;

-- Verify only genuine, domain-accurate interactive checkers remain:
select slug, title, region, rulepack_spec->>'id' as rulepack_id
from public.workspace_live_programs
where rulepack_spec <> '{}'::jsonb and questions_spec <> '{}'::jsonb
order by region, title;
