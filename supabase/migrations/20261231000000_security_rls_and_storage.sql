-- Prysma Supabase Security, Grants, RLS Optimization & Avatar Storage Policies

CREATE SCHEMA IF NOT EXISTS private;
REVOKE ALL ON SCHEMA private FROM PUBLIC, anon, authenticated;
GRANT USAGE ON SCHEMA private TO postgres, service_role;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
  REVOKE TRUNCATE ON TABLES FROM PUBLIC, anon, authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
  GRANT ALL ON TABLES TO service_role;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
  GRANT ALL ON SEQUENCES TO service_role;

REVOKE TRUNCATE ON ALL TABLES IN SCHEMA public FROM PUBLIC, anon, authenticated;

GRANT USAGE ON SCHEMA public TO anon, authenticated, service_role;
GRANT ALL ON ALL TABLES IN SCHEMA public TO service_role;
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO service_role;

GRANT SELECT ON public.anatomy_questions TO anon, authenticated;
GRANT SELECT ON public.achievement_definitions TO anon, authenticated;
GRANT SELECT, INSERT, UPDATE ON public.profiles TO authenticated;
GRANT SELECT, INSERT, DELETE ON public.user_follows TO authenticated;
GRANT SELECT, INSERT, UPDATE ON public.user_achievements TO authenticated;

ALTER VIEW public.public_profiles SET (security_invoker = true);
REVOKE ALL ON public.public_profiles FROM PUBLIC, anon;
GRANT SELECT ON public.public_profiles TO authenticated, service_role;

-- RLS policies optimized with InitPlan (select auth.uid())
ALTER POLICY "profiles_insert_own" ON public.profiles
  WITH CHECK ((select auth.uid()) = id);

ALTER POLICY "profiles_select_own_or_admin" ON public.profiles
  USING (((select auth.uid()) = id) OR (select public.is_prysma_admin()));

ALTER POLICY "profiles_update_own" ON public.profiles
  USING ((select auth.uid()) = id)
  WITH CHECK ((select auth.uid()) = id);

ALTER POLICY "Users read own achievements" ON public.user_achievements
  USING ((select auth.uid()) = user_id);

ALTER POLICY "Users upsert own achievements" ON public.user_achievements
  WITH CHECK ((select auth.uid()) = user_id);

ALTER POLICY "Users update own achievements" ON public.user_achievements
  USING ((select auth.uid()) = user_id)
  WITH CHECK ((select auth.uid()) = user_id);

ALTER POLICY "follows_insert_own" ON public.user_follows
  WITH CHECK (((select auth.uid()) = follower_id) AND (follower_id <> following_id));

ALTER POLICY "follows_delete_own" ON public.user_follows
  USING ((select auth.uid()) = follower_id);

-- Storage RLS policies for user avatars (assets/avatars/<user_id>/...)
CREATE POLICY "Public read user avatars" ON storage.objects
  FOR SELECT TO public
  USING ((bucket_id = 'assets'::text) AND ((storage.foldername(name))[1] = 'avatars'::text));

CREATE POLICY "Users upload own avatar" ON storage.objects
  FOR INSERT TO authenticated
  WITH CHECK (
    (bucket_id = 'assets'::text)
    AND ((storage.foldername(name))[1] = 'avatars'::text)
    AND ((storage.foldername(name))[2] = ((select auth.uid()))::text)
  );

CREATE POLICY "Users update own avatar" ON storage.objects
  FOR UPDATE TO authenticated
  USING (
    (bucket_id = 'assets'::text)
    AND ((storage.foldername(name))[1] = 'avatars'::text)
    AND ((storage.foldername(name))[2] = ((select auth.uid()))::text)
  )
  WITH CHECK (
    (bucket_id = 'assets'::text)
    AND ((storage.foldername(name))[1] = 'avatars'::text)
    AND ((storage.foldername(name))[2] = ((select auth.uid()))::text)
  );

CREATE POLICY "Users delete own avatar" ON storage.objects
  FOR DELETE TO authenticated
  USING (
    (bucket_id = 'assets'::text)
    AND ((storage.foldername(name))[1] = 'avatars'::text)
    AND ((storage.foldername(name))[2] = ((select auth.uid()))::text)
  );
