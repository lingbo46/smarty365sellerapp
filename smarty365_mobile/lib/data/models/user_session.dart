class UserSession {
  const UserSession({
    required this.accessToken,
    required this.refreshToken,
    required this.displayName,
    required this.email,
  });

  final String accessToken;
  final String refreshToken;
  final String displayName;
  final String email;
}
