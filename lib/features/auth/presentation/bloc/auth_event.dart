abstract class AuthEvent {}

class RegisterSubmitted extends AuthEvent {
  final String name, phone, password;
  RegisterSubmitted(this.name, this.phone, this.password);
}

class OtpSubmitted extends AuthEvent {
  final String phone, otp;
  OtpSubmitted(this.phone, this.otp);
}

class LoginSubmitted extends AuthEvent {
  final String phone, password;
  LoginSubmitted(this.phone, this.password);
}