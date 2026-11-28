/// Build-time Supabase backend configuration for the app.
///
/// The app operator configures a single hosted Supabase project at build/run
/// time using `--dart-define` or `--dart-define-from-file=.env`:
///
/// ```bash
/// flutter run \
///   --dart-define=SUPABASE_URL=https://your-project.supabase.co \
///   --dart-define=SUPABASE_ANON_KEY=your-anon-key
/// ```
///
/// End users never enter Supabase project URLs or API keys; they simply sign in
/// or create an account inside the app. If these values are omitted, the app
/// runs in offline-only mode.
class SupabaseConfig {
  const SupabaseConfig._();

  static const String url = String.fromEnvironment('SUPABASE_URL');
  static const String anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  static bool get isConfigured =>
      url.trim().isNotEmpty && anonKey.trim().isNotEmpty;
}
