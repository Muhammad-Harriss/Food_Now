

import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  SupabaseService._();
  static final SupabaseService instance = SupabaseService._();

  final SupabaseClient _client = Supabase.instance.client;

  // ── Current logged in user ────────────────────────────
  User? get currentUser => _client.auth.currentUser;
  bool  get isLoggedIn  => currentUser != null;

  // ── Sign Up ───────────────────────────────────────────
  Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String name,
    required String address,
  }) async {
    // 1. Create auth user
    final response = await _client.auth.signUp(
      email   : email,
      password: password,
    );

    // 2. Save profile to profiles table
    if (response.user != null) {
      await _client.from('profiles').insert({
        'id'     : response.user!.id,
        'name'   : name,
        'email'  : email,
        'address': address,
      });
    }

    return response;
  }

  // ── Sign In ───────────────────────────────────────────
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await _client.auth.signInWithPassword(
      email   : email,
      password: password,
    );
  }

  // ── Sign Out ──────────────────────────────────────────
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  // ── Get profile from Supabase ─────────────────────────
  Future<Map<String, dynamic>?> getProfile() async {
    if (currentUser == null) return null;

    final response = await _client
        .from('profiles')
        .select()
        .eq('id', currentUser!.id)
        .single();

    return response;
  }

  // ── Update profile ────────────────────────────────────
  Future<void> updateProfile({
    required String name,
    required String address,
  }) async {
    if (currentUser == null) return;

    await _client.from('profiles').update({
      'name'   : name,
      'address': address,
    }).eq('id', currentUser!.id);
  }
}