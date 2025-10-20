part of 'profile_bloc.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class LoadProfileRequested extends ProfileEvent {
  const LoadProfileRequested();
}

class UpdateProfileRequested extends ProfileEvent {
  final String name;
  final String? phone;
  final String? avatar;

  const UpdateProfileRequested({
    required this.name,
    this.phone,
    this.avatar,
  });

  @override
  List<Object?> get props => [name, phone, avatar];
}

class LogoutRequested extends ProfileEvent {
  const LogoutRequested();
}
