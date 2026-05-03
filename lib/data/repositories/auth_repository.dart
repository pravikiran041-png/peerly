import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/campus_model.dart';
import '../models/profile_model.dart';

class AuthRepository {
  final SupabaseClient _client = Supabase.instance.client;

  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;
  User? get currentUser => _client.auth.currentUser;

  Future<CampusModel?> detectCampusFromEmail(String email) async {
    final domain = email.split('@').last.trim().toLowerCase();
    print('DEBUG: Searching for campus with domain: $domain');
    
    try {
      final response = await _client
          .from('campuses')
          .select()
          .eq('email_domain', domain)
          .maybeSingle();

      print('DEBUG: Raw Supabase response: $response');

      if (response != null) {
        print('DEBUG: Found campus: ${response['name']}');
        return CampusModel.fromJson(response);
      }
      print('DEBUG: No campus found for domain: "$domain" (check for extra spaces in DB)');
    } catch (e) {
      print('DEBUG: Error detecting campus: $e');
    }
    return null;
  }

  Future<AuthResponse> signUp({
    required String email,
    required String password,
  }) async {
    return await _client.auth.signUp(
      email: email,
      password: password,
    );
  }

  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  Future<ProfileModel?> getProfile(String userId) async {
    final response = await _client
        .from('profiles')
        .select('*, campuses(*)')
        .eq('id', userId)
        .maybeSingle();

    if (response != null) {
      return ProfileModel.fromJson(response);
    }
    return null;
  }

  Future<void> updateProfile(ProfileModel profile) async {
    await _client.from('profiles').upsert(profile.toJson());
  }

  Future<bool> isUsernameAvailable(String username) async {
    final response = await _client
        .from('profiles')
        .select('username')
        .eq('username', username)
        .maybeSingle();
    
    return response == null;
  }
}
