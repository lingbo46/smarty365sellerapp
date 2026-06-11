import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';

import '../../data/models/user_session.dart';
import '../../data/repositories/auth_repository.dart';

class AuthState {
  const AuthState({
    required this.loading,
    required this.initialized,
    this.session,
    this.error,
  });

  const AuthState.initial()
    : loading = true,
      initialized = false,
      session = null,
      error = null;

  final bool loading;
  final bool initialized;
  final UserSession? session;
  final String? error;

  bool get signedIn => session != null;

  AuthState copyWith({
    bool? loading,
    bool? initialized,
    Object? session = _sentinel,
    Object? error = _sentinel,
  }) {
    return AuthState(
      loading: loading ?? this.loading,
      initialized: initialized ?? this.initialized,
      session: session == _sentinel ? this.session : session as UserSession?,
      error: error == _sentinel ? this.error : error as String?,
    );
  }
}

class AuthController extends Notifier<AuthState> {
  late final AuthRepository _repository;
  bool _restoreStarted = false;

  @override
  AuthState build() {
    _repository = ref.watch(authRepositoryProvider);
    if (!_restoreStarted) {
      _restoreStarted = true;
      Future.microtask(restore);
    }
    return const AuthState.initial();
  }

  Future<void> restore() async {
    final session = await _repository.restoreSession();
    state = AuthState(loading: false, initialized: true, session: session);
  }

  Future<void> signIn(String username, String password) async {
    state = state.copyWith(loading: true, error: null);
    try {
      final session = await _repository.signIn(
        username: username,
        password: password,
      );
      state = AuthState(loading: false, initialized: true, session: session);
    } catch (_) {
      state = state.copyWith(loading: false, error: '登录失败，请稍后再试');
    }
  }

  Future<void> signInWithBiometrics() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final auth = LocalAuthentication();
      final supported = await auth.isDeviceSupported();
      if (supported) {
        await auth.authenticate(localizedReason: '使用 Face ID / Touch ID 登录');
      }
      final session = await _repository.signInWithBiometrics();
      state = AuthState(loading: false, initialized: true, session: session);
    } catch (_) {
      state = state.copyWith(loading: false, error: '无法使用生物识别登录');
    }
  }

  Future<void> signOut() async {
    await _repository.signOut();
    state = const AuthState(loading: false, initialized: true);
  }
}

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);

const _sentinel = Object();
