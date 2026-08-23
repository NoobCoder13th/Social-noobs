import 'package:riverpod/riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final supaClientProvider = Provider<SupabaseClient>((ref) {
  return Supabase.instance.client;
});

final authStateProvider = StreamProvider((ref) {
  return ref.watch(supaClientProvider).auth.onAuthStateChange;
});

final currentUserProvider = Provider((ref) {
  final user = ref.watch(supaClientProvider).auth.currentUser;
  if (user == null) {
    return null;
  }
  return user.id;
});
