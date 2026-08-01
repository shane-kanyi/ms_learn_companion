/// Central place for build-time, non-secret configuration.
///
/// Real secrets (Microsoft client secrets, Claude API keys, Supabase
/// service-role keys) must never live here or anywhere in the Flutter
/// app — they belong in Supabase Edge Function secrets only.
class AppConfig {
  const AppConfig._();

  /// When true, the app uses local mock data instead of calling Supabase
  /// Edge Functions / the Microsoft Learn Platform API. This lets
  /// development continue before Microsoft Entra ID onboarding is done.
  ///
  /// Toggle with: --dart-define=USE_MOCK_DATA=false
  static const bool useMockData = bool.fromEnvironment(
    'USE_MOCK_DATA',
    defaultValue: true,
  );

  /// Base URL for Supabase Edge Functions. Flutter never talks to
  /// Microsoft Learn or Claude directly — only to this backend.
  static const String supabaseUrl = String.fromEnvironment('SUPABASE_URL');

  /// Public anon key — safe to embed in the client by design (Supabase
  /// Row Level Security enforces access, not secrecy of this key).
  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
  );
}
