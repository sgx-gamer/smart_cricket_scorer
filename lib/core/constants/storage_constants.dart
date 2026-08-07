/// Names/keys used by local storage (Isar) and secure storage.
///
/// Isar collection names are declared here as each feature phase adds
/// its schema, so the full list of local collections is always visible
/// in one place instead of scattered across feature folders.
class StorageConstants {
  StorageConstants._();

  static const String isarDbName = 'smart_cricket_scorer_db';

  // Secure storage keys (populated starting Phase 1 — Authentication)
  static const String keyAuthToken = 'auth_token';
  static const String keyRefreshToken = 'refresh_token';
  static const String keyCurrentUserId = 'current_user_id';

  // Isar collection name registry — appended per phase, never renamed
  // once a schema ships (Database Consistency rule).
  // Phase 1: 'users'
  // Phase 2: 'teams'
  // Phase 3: 'players'
  // Phase 4: 'grounds'
  // Phase 5: 'tournaments'
  // Phase 6: 'matches'
  // Phase 7: 'innings', 'overs', 'balls'
  // Phase 8: 'statistics'
  // Phase 9: 'reports'
  // Phase 10: 'settings', 'notifications'
  // Phase 11: 'backups', 'sync_queue'
}
