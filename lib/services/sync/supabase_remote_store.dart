import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'remote_store.dart';

class SupabaseRemoteStore implements RemoteStore {
  SupabaseRemoteStore(this.client);
  final SupabaseClient client;

  @override
  Future<void> upsert(
    String table,
    List<Map<String, dynamic>> rows, {
    required String onConflict,
  }) async {
    await client.from(table).upsert(rows, onConflict: onConflict);
  }

  @override
  Future<List<Map<String, dynamic>>> changedSince(
    String table,
    String userId,
    DateTime? since,
  ) async {
    final ownerColumn = table == 'profiles' ? 'id' : 'user_id';
    var q = client.from(table).select().eq(ownerColumn, userId);
    if (since != null) {
      q = q.gt('updated_at', since.toUtc().toIso8601String());
    }
    final res = await q.order('updated_at').limit(5000);
    return List<Map<String, dynamic>>.from(res);
  }

  @override
  Future<void> deleteAccount() async {
    await client.rpc('delete_my_account');
  }
}

/// Persists the Supabase session in the platform keychain / keystore
/// instead of plain SharedPreferences.
class SecureSessionStorage extends LocalStorage {
  SecureSessionStorage();
  static const _key = 'hydratrack.supabase.session';
  final _storage = const FlutterSecureStorage();

  @override
  Future<void> initialize() async {}

  @override
  Future<String?> accessToken() => _storage.read(key: _key);

  @override
  Future<bool> hasAccessToken() => _storage.containsKey(key: _key);

  @override
  Future<void> persistSession(String persistSessionString) =>
      _storage.write(key: _key, value: persistSessionString);

  @override
  Future<void> removePersistedSession() => _storage.delete(key: _key);
}
