
enum UserRole { patient, doctor, staff }

class UserModel {
  final String uid;
  final String email;
  final String fullName;
  final String phone;
  final UserRole role;
  final DateTime createdAt;
  final Map<String, dynamic>? additionalData;

  UserModel({
    required this.uid,
    required this.email,
    required this.fullName,
    required this.phone,
    required this.role,
    required this.createdAt,
    this.additionalData,
  });

  factory UserModel.fromMap(Map<String, dynamic> map, String uid) {
    return UserModel(
      uid: uid,
      email: map['email'] ?? '',
      fullName: map['fullName'] ?? '',
      phone: map['phone'] ?? '',
      role: UserRole.values.firstWhere(
            (r) => r.name == map['role'],
        orElse: () => UserRole.patient,
      ),
      createdAt: (map['createdAt'] as dynamic)?.toDate() ?? DateTime.now(),
      additionalData: map['additionalData'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'fullName': fullName,
      'phone': phone,
      'role': role.name,
      'createdAt': createdAt,
      'additionalData': additionalData,
    };
  }

  UserModel copyWith({
    String? uid,
    String? email,
    String? fullName,
    String? phone,
    UserRole? role,
    DateTime? createdAt,
    Map<String, dynamic>? additionalData,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      additionalData: additionalData ?? this.additionalData,
    );
  }
}

// Role-specific models
class PatientModel {
  final String uid;
  final String userId;
  final String? bloodGroup;
  final DateTime? dateOfBirth;
  final List<String> allergies;
  final List<String> medicalHistory;

  PatientModel({
    required this.uid,
    required this.userId,
    this.bloodGroup,
    this.dateOfBirth,
    this.allergies = const [],
    this.medicalHistory = const [],
  });

  Map<String, dynamic> toMap() => {
    'userId': userId,
    'bloodGroup': bloodGroup,
    'dateOfBirth': dateOfBirth,
    'allergies': allergies,
    'medicalHistory': medicalHistory,
    'createdAt': DateTime.now(),
  };
}

class DoctorModel {
  final String uid;
  final String userId;
  final String? specialization;
  final String? licenseNumber;
  final int? yearsOfExperience;
  final List<String> departments;

  DoctorModel({
    required this.uid,
    required this.userId,
    this.specialization,
    this.licenseNumber,
    this.yearsOfExperience,
    this.departments = const [],
  });

  Map<String, dynamic> toMap() => {
    'userId': userId,
    'specialization': specialization,
    'licenseNumber': licenseNumber,
    'yearsOfExperience': yearsOfExperience,
    'departments': departments,
    'createdAt': DateTime.now(),
  };
}

class StaffModel {
  final String uid;
  final String userId;
  final String? department;
  final String? staffId;
  final String? designation;

  StaffModel({
    required this.uid,
    required this.userId,
    this.department,
    this.staffId,
    this.designation,
  });

  Map<String, dynamic> toMap() => {
    'userId': userId,
    'department': department,
    'staffId': staffId,
    'designation': designation,
    'createdAt': DateTime.now(),
  };
}