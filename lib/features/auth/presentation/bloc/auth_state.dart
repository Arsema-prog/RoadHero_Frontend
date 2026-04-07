abstract class AuthState {}

class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}
class OtpRequiredState extends AuthState { final String phone; OtpRequiredState(this.phone); }
class AuthenticatedState extends AuthState { final String token; AuthenticatedState(this.token); }
class AuthError extends AuthState { final String message; AuthError(this.message); }