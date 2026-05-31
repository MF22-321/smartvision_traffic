import 'package:flutter_dashboard/core/config/api_config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  const SupabaseService();

  Future<void> initialize() async {
    if (ApiConfig.supabaseUrl.isEmpty || ApiConfig.supabaseAnonKey.isEmpty) {
      return;
    }
    await Supabase.initialize(
      url: ApiConfig.supabaseUrl,
      anonKey: ApiConfig.supabaseAnonKey,
    );
  }

  SupabaseClient? get client {
    try {
      return Supabase.instance.client;
    } catch (_) {
      return null;
    }
  }
}
