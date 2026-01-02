

class UserModel {
  final String userId;
  final String groupId;
  final String branchLocation;
  final String username;
  final String email;
  final String phone;
  final bool isActive;
  final String profileImageOriginal;
  final String profileImageCropped;
  final String sapEmp;
  final bool isSuper;
  final String regionId;
  final String companyCode;
  final String sapStatus;
  final String slsOrg;
  final int totalReceipts;

  const UserModel({
    required this.userId,
    required this.groupId,
    required this.branchLocation,
    required this.username,
    required this.email,
    required this.phone,
    required this.isActive,
    required this.profileImageOriginal,
    required this.profileImageCropped,
    required this.sapEmp,
    required this.isSuper,
    required this.regionId,
    required this.companyCode,
    required this.sapStatus,
    required this.slsOrg,
    required this.totalReceipts,
  });

  /// Convert UserModel → Map<String, dynamic>
  Map<String, dynamic> toJson() => {
    'userId': userId,
    'groupId': groupId,
    'branchLocation': branchLocation,
    'username': username,
    'email': email,
    'phone': phone,
    'isActive': isActive,
    'profileImageOriginal': profileImageOriginal,
    'profileImageCropped': profileImageCropped,
    'sapEmp': sapEmp,
    'isSuper': isSuper,
    'regionId': regionId,
    'companyCode': companyCode,
    'sapStatus': sapStatus,
    'slsOrg': slsOrg,
    'totalReceipts': totalReceipts,
  };

  /// Create UserModel from Map<String, dynamic>
  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    userId: json['userId'] ?? '',
    groupId: json['groupId'] ?? '',
    branchLocation: json['branchLocation'] ?? '',
    username: json['username'] ?? '',
    email: json['email'] ?? '',
    phone: json['phone'] ?? '',
    isActive: json['isActive'] ?? false,
    profileImageOriginal: json['profileImageOriginal'] ?? '',
    profileImageCropped: json['profileImageCropped'] ?? '',
    sapEmp: json['sapEmp'] ?? '',
    isSuper: json['isSuper'] ?? false,
    regionId: json['regionId'] ?? '',
    companyCode: json['companyCode'] ?? '',
    sapStatus: json['sapStatus'] ?? '',
    slsOrg: json['slsOrg'] ?? '',
    totalReceipts: json['totalReceipts'] ?? 0,
  );
}
