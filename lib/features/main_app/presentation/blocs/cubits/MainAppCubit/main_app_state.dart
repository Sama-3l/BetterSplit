part of 'main_app_cubit.dart';

@immutable
sealed class MainAppState {
  final String? phoneNumber;
  final UserEntity? user;
  final bool onboaring;
  final List<TripEntity> trips;
  final int tab;

  const MainAppState({
    this.user,
    this.phoneNumber,
    required this.trips,
    required this.onboaring,
    this.tab = 0,
  });

  MainAppState copyWith({
    UserEntity? user,
    List<TripEntity>? trips,
    bool? onboaring,
    String? phoneNumber,
    int? tab,
  }) => MainAppUpdate(
    user: user ?? this.user,
    trips: trips ?? this.trips,
    tab: tab ?? this.tab,
    onboaring: onboaring ?? this.onboaring,
    phoneNumber: phoneNumber ?? this.phoneNumber,
  );
}

final class MainAppInitial extends MainAppState {
  const MainAppInitial({
    super.user,
    required super.trips,
    required super.onboaring,
    super.tab,
    super.phoneNumber,
  });
}

final class MainAppLoading extends MainAppState {
  const MainAppLoading({
    super.user,
    required super.trips,
    required super.onboaring,
    super.tab,
    super.phoneNumber,
  });
}

final class MainAppUpdate extends MainAppState {
  const MainAppUpdate({
    super.user,
    required super.trips,
    required super.onboaring,
    super.tab,
    super.phoneNumber,
  });
}
