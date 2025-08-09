import 'package:equatable/equatable.dart';

class UserPreferences extends Equatable {
  const UserPreferences({
    required this.dietaryRestrictions,
    required this.allergens,
    required this.spiceLevel,
    required this.notificationsEnabled,
  });

  final List<String> dietaryRestrictions;
  final List<String> allergens;
  final int spiceLevel; // 1-5 scale
  final bool notificationsEnabled;

  UserPreferences copyWith({
    List<String>? dietaryRestrictions,
    List<String>? allergens,
    int? spiceLevel,
    bool? notificationsEnabled,
  }) {
    return UserPreferences(
      dietaryRestrictions: dietaryRestrictions ?? this.dietaryRestrictions,
      allergens: allergens ?? this.allergens,
      spiceLevel: spiceLevel ?? this.spiceLevel,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }

  @override
  List<Object?> get props => [
        dietaryRestrictions,
        allergens,
        spiceLevel,
        notificationsEnabled,
      ];
}
