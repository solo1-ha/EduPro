-- EduPro Marketplace: RLS policies
-- Lecture publique pour visiteurs, écriture réservée aux utilisateurs authentifiés.

-- ========== teachers_profiles ==========
-- Tout le monde (anon + authenticated) peut lire les profils enseignants.
ALTER TABLE IF EXISTS public.teachers_profiles ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "teachers_profiles_select_public" ON public.teachers_profiles;
CREATE POLICY "teachers_profiles_select_public"
  ON public.teachers_profiles
  FOR SELECT
  TO public
  USING (true);

-- Les enseignants peuvent mettre à jour leur propre profil (optionnel).
DROP POLICY IF EXISTS "teachers_profiles_update_own" ON public.teachers_profiles;
CREATE POLICY "teachers_profiles_update_own"
  ON public.teachers_profiles
  FOR UPDATE
  TO authenticated
  USING (auth.uid() = id);

-- ========== reviews ==========
-- Lecture publique des avis (si la table existe).
DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'reviews') THEN
    EXECUTE 'ALTER TABLE public.reviews ENABLE ROW LEVEL SECURITY';
    EXECUTE 'DROP POLICY IF EXISTS "reviews_select_public" ON public.reviews';
    EXECUTE 'CREATE POLICY "reviews_select_public" ON public.reviews FOR SELECT TO public USING (true)';
    -- Seuls les utilisateurs connectés peuvent insérer un avis.
    EXECUTE 'DROP POLICY IF EXISTS "reviews_insert_authenticated" ON public.reviews';
    EXECUTE 'CREATE POLICY "reviews_insert_authenticated" ON public.reviews FOR INSERT TO authenticated WITH CHECK (auth.uid() IS NOT NULL)';
  END IF;
END $$;

-- ========== bookings ==========
-- Réservations : création uniquement pour les utilisateurs authentifiés.
ALTER TABLE IF EXISTS public.bookings ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "bookings_insert_authenticated" ON public.bookings;
CREATE POLICY "bookings_insert_authenticated"
  ON public.bookings
  FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = student_id);

-- Un utilisateur ne voit que ses propres réservations.
DROP POLICY IF EXISTS "bookings_select_own" ON public.bookings;
CREATE POLICY "bookings_select_own"
  ON public.bookings
  FOR SELECT
  TO authenticated
  USING (
    auth.uid() = student_id
    OR auth.uid()::text IN (
      SELECT id::text FROM public.teachers_profiles WHERE id = teacher_id
    )
  );

-- Mise à jour (annulation, confirmation) : enseignant ou étudiant concerné.
DROP POLICY IF EXISTS "bookings_update_own" ON public.bookings;
CREATE POLICY "bookings_update_own"
  ON public.bookings
  FOR UPDATE
  TO authenticated
  USING (
    auth.uid() = student_id
    OR auth.uid()::text IN (
      SELECT id::text FROM public.teachers_profiles WHERE id = teacher_id
    )
  )
  WITH CHECK (true);
