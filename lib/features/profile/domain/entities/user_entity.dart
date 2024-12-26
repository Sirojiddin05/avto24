import 'package:avto_24_navigator_package/features/profile/domain/entities/currency_entity.dart';

class UserEntity {
  const UserEntity({
    this.id = -1,
    this.firstName = '',
    this.lastName = '',
    this.middleName = '',
    this.dateOfBirth = '',
    this.phone = '',
    this.photo = '',
    this.gender = '',
    this.isNotificationEnabled = false,
    this.notificationCount = 0,
    this.language = 'uz',
    this.balance = '',
    this.currency = const CurrencyEntity(),
  });

  final int id;
  final String firstName;
  final String lastName;
  final String middleName;
  final String photo;
  final String phone;
  final String balance;
  final String dateOfBirth;
  final String language;
  final int notificationCount;
  final String gender;
  final bool isNotificationEnabled;
  @CurrencyConverter()
  final CurrencyEntity currency;

  UserEntity copyWith({
    String? firstName,
    String? lastName,
    String? photo,
    String? phone,
    String? balance,
    String? dateOfBirth,
    String? language,
    int? notificationCount,
    bool? isNotificationEnabled,
    String? gender,
    CurrencyEntity? currency,
  }) {
    return UserEntity(
      id: id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      photo: photo ?? this.photo,
      phone: phone ?? this.phone,
      balance: balance ?? this.balance,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      language: language ?? this.language,
      notificationCount: notificationCount ?? this.notificationCount,
      isNotificationEnabled: isNotificationEnabled ?? this.isNotificationEnabled,
      gender: gender ?? this.gender,
      currency: currency ?? this.currency,
    );
  }
}
