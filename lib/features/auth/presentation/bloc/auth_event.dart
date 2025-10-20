part of 'auth_bloc.dart';

/// أحداث المصادقة (Auth Events)
abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

/// حدث طلب تسجيل الدخول
class LoginRequested extends AuthEvent {
  final String email;
  final String password;

  const LoginRequested({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [email, password];
}

/// حدث طلب التسجيل
class RegisterRequested extends AuthEvent {
  final String email;
  final String password;
  final String name;
  final String role;
  final String? phone;

  const RegisterRequested({
    required this.email,
    required this.password,
    required this.name,
    required this.role,
    this.phone,
  });

  @override
  List<Object?> get props => [email, password, name, role, phone];
}

/// حدث طلب تسجيل الخروج
class LogoutRequested extends AuthEvent {
  const LogoutRequested();
}
