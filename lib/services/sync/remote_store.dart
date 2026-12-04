/// Minimal remote API the sync engine needs. Implemented by Supabase in the
/// app and by an in-memory fake in tests.
abstract class RemoteStore {
  /// Insert-or-update [rows] in [table], resolving conflicts on the
  /// comma-separated [onConflict] columns.
  Future<void> upsert(
    String table,
    List<Map<String, dynamic>> rows, {
    required String onConflict,
  });

  /// Rows of the signed-in user changed after [since] (all rows if null).
  Future<List<Map<String, dynamic>>> changedSince(
    String table,
    String userId,
    DateTime? since,
  );

  /// Deletes the signed-in user's account and all cloud data (server side,
  /// via a SECURITY DEFINER function — no service key on the device).
  Future<void> deleteAccount();
}
