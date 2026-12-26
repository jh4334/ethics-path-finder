-- 여러 번 실행해도 결과가 같다.
-- 지금 공개된 화면(학생 체험)은 이 표를 쓰지 않으므로 화면에는 영향이 없다.
BEGIN;

DROP POLICY IF EXISTS "Anyone can read sessions" ON public.sessions;
REVOKE SELECT ON TABLE public.sessions FROM PUBLIC, anon, authenticated;

COMMIT;
