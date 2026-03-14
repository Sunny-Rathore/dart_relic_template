/// Central place for all application-wide constants.
/// Never hardcode these strings across the codebase — always import from here.
class AppConstants {
  AppConstants._();

  // ─── MongoDB Collection Names ─────────────────────────────────────────
  static const String usersCollection = 'users';
  static const String addressCollection = 'addresses';
  static const String categoriesCollection = 'categories';
  static const String applicationsCollection = 'applications';
  static const String roomCollection = 'rooms';

  // ─── JWT ──────────────────────────────────────────────────────────────
  /// In production this MUST come from an env variable. See [Env].
  static const String jwtSecretFallback = 'SUPER_SECRET_KEY';
  static const Duration jwtExpiry = Duration(hours: 24);

  // ─── Pagination Defaults ──────────────────────────────────────────────
  static const int defaultPage = 1;
  static const int defaultLimit = 10;

  // ─── Auth Header ─────────────────────────────────────────────────────
  static const String authIdHeader = 'x-auth-id';
}
