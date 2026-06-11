import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/api_client.dart';
import '../api/token_store.dart';
import '../models/user_session.dart';

abstract class AuthRepository {
  Future<UserSession?> restoreSession();
  Future<UserSession> signIn({
    required String username,
    required String password,
  });
  Future<UserSession> signInWithBiometrics();
  Future<void> signOut();
}

class MockAuthRepository implements AuthRepository {
  MockAuthRepository(this._tokenStore);

  final TokenStore _tokenStore;

  @override
  Future<UserSession?> restoreSession() async {
    final tokens = await _tokenStore.read();
    if (tokens == null) return null;
    return UserSession(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken,
      displayName: 'Ling',
      email: 'customer@example.com',
    );
  }

  @override
  Future<UserSession> signIn({
    required String username,
    required String password,
  }) async {
    final session = UserSession(
      accessToken: 'mock-access-token',
      refreshToken: 'mock-refresh-token',
      displayName: username.isEmpty ? 'Ling' : username,
      email: username.contains('@') ? username : 'customer@example.com',
    );
    await _tokenStore.save(
      TokenPair(
        accessToken: session.accessToken,
        refreshToken: session.refreshToken,
      ),
    );
    return session;
  }

  @override
  Future<UserSession> signInWithBiometrics() {
    return signIn(username: 'Ling', password: 'biometric');
  }

  @override
  Future<void> signOut() => _tokenStore.clear();
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return MockAuthRepository(ref.watch(tokenStoreProvider));
});
