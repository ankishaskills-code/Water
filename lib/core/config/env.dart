/// Build-time configuration, supplied with `--dart-define-from-file=env.json`
/// (see `env.example.json`). No secrets are compiled in: only the Supabase
/// project URL and its *publishable* (anon) key, which are designed to be
/// public and are protected by Row Level Security. The service-role key must
/// never be placed here.
class Env {
  Env._();

  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );
  static const privacyPolicyUrl = String.fromEnvironment('PRIVACY_POLICY_URL');
  static const supportEmail = String.fromEnvironment('SUPPORT_EMAIL');

  /// Public GitHub repository whose Releases announce app updates
  /// (owner/name). Set to an empty string to turn update checks off.
  static const updateRepo = String.fromEnvironment(
    'UPDATE_REPO',
    defaultValue: 'ankishaskills-code/Water',
  );

  static bool get isCloudConfigured =>
      supabaseUrl.isNotEmpty && supabasePublishableKey.isNotEmpty;
}
