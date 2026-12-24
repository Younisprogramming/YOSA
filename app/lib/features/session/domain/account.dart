import 'package:freezed_annotation/freezed_annotation.dart';

part 'account.freezed.dart';
part 'account.g.dart';

@freezed
abstract class Account with _$Account {
  const factory Account({
    required int id,
    required String name,
    required bool isGuest,
    required String locale,
    required String digitStyle,
    required bool hasProfile,
    @Default([]) List<String> entitlements,
  }) = _Account;

  factory Account.fromJson(Map<String, dynamic> json) =>
      _$AccountFromJson(json);
}

@freezed
abstract class Profile with _$Profile {
  const factory Profile({
    required String gender,
    required String birthDate,
    required double weightKg,
    required double heightCm,
    required String activityLevel,
    required String goal,
    required int mealsPerDay,
  }) = _Profile;

  factory Profile.fromJson(Map<String, dynamic> json) =>
      _$ProfileFromJson(json);
}
