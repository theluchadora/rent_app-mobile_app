enum UserRole { owner, tenant, admin }
enum AccountStatus { active, inactive, suspended }

class User {
  final String id;
  final String email;
  final String firstName;
  final String? middleName;
  final String lastName;
  final String? phoneNumber;
  final UserRole role;
  final AccountStatus accountStatus;
  final String? profilePictureUrl;
  final DateTime createdAt;
  final DateTime? updatedAt;

  User({
    required this.id,
    required this.email,
    required this.firstName,
    this.middleName,
    required this.lastName,
    this.phoneNumber,
    required this.role,
    required this.accountStatus,
    this.profilePictureUrl,
    required this.createdAt,
    this.updatedAt,
  });

  // Factory to create User from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      firstName: json['firstName'],
      middleName: json['middleName'],
      lastName: json['lastName'],
      phoneNumber: json['phoneNumber'],
      role: UserRole.values.firstWhere(
            (e) => e.toString().split('.').last.toUpperCase() == json['role'],
        orElse: () => UserRole.tenant,
      ),
      accountStatus: AccountStatus.values.firstWhere(
            (e) => e.toString().split('.').last.toUpperCase() == json['accountStatus'],
        orElse: () => AccountStatus.inactive,
      ),
      profilePictureUrl: json['profilePictureUrl'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }

  // Convert User to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'firstName': firstName,
      'middleName': middleName,
      'lastName': lastName,
      'phoneNumber': phoneNumber,
      'role': role.toString().split('.').last.toUpperCase(),
      'accountStatus': accountStatus.toString().split('.').last.toUpperCase(),
      'profilePictureUrl': profilePictureUrl,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
}