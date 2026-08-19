
-- 1. Replace insert policy to lock status to 'new'
DROP POLICY IF EXISTS "Anyone can submit a commission request" ON public.commission_requests;

CREATE POLICY "Anyone can submit a commission request"
ON public.commission_requests
FOR INSERT
TO anon, authenticated
WITH CHECK (
  status = 'new'
  AND length(name) BETWEEN 1 AND 100
  AND length(email) BETWEEN 3 AND 255
  AND email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$'
  AND length(message) BETWEEN 10 AND 2000
  AND (phone IS NULL OR length(phone) <= 50)
  AND (project_type IS NULL OR length(project_type) <= 100)
  AND (budget_range IS NULL OR length(budget_range) <= 50)
  AND (timeline IS NULL OR length(timeline) <= 200)
  AND (references_url IS NULL OR length(references_url) <= 500)
  AND (package_slug IS NULL OR length(package_slug) <= 100)
);

-- 2. Restrict direct EXECUTE on the SECURITY DEFINER role-check function.
-- RLS policies still evaluate it (definer rights), but clients can't call it via the API.
REVOKE EXECUTE ON FUNCTION public.has_role(uuid, public.app_role) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.has_role(uuid, public.app_role) TO service_role;
