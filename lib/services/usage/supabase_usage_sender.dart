import 'package:supabase_flutter/supabase_flutter.dart';

import 'usage_stats_service.dart';

/// Calls the `record_install_ping` / `forget_install` RPCs. Works signed in
/// or signed out (publishable key only; RLS blocks any table access).
class SupabaseUsageSender implements UsageStatsSender {
  SupabaseUsageSender(this.client);
  final SupabaseClient client;

  @override
  Future<void> send(UsagePing ping) =>
      client.rpc<void>('record_install_ping', params: ping.toParams());

  @override
  Future<void> forget(String installId) =>
      client.rpc<void>('forget_install', params: {'p_install_id': installId});
}
