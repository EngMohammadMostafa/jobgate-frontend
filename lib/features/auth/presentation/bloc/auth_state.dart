part of 'auth_bloc.dart';

/// حالات المصادقة (Auth States)
abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// الحالة الأولية
class AuthInitial extends AuthState {}

/// حالة التحميل
class AuthLoading extends AuthState {}

/// حالة المصادقة الناجحة
class AuthAuthenticated extends AuthState {
  final UserEntity user;

  const AuthAuthenticated(this.user);

  @override
  List<Object?> get props => [user];
}

/// حالة عدم المصادقة
class AuthUnauthenticated extends AuthState {}

/// حالة الخطأ
class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}
