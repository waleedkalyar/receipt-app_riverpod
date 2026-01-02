

class LoginResponse {
  LoginResponse({
    this.userID,
    this.groupID,
    this.branchLocation,
    this.username,
    this.email,
    this.phone,
    this.isActive,
    this.profileImageOriginal,
    this.profileImageCropped,
    this.sapEmp,
    this.isSuper,
    this.regionID,
    this.companyCode,
    this.sapStatus,
    this.slsOrg,
    this.token,
  });

  LoginResponse.fromJson(dynamic json) {
    userID = json['id'];
    groupID = json['GroupID'];
    branchLocation = json['branchLocation'];
    username = json['name'];
    email = json['email'];
    phone = json['phone'];
    isActive = json['IsActive'];
    profileImageOriginal = json['profileImageOriginal'];
    profileImageCropped = json['profileImageCropped'];
    sapEmp = json['sap_emp'];
    isSuper = json['isSuper'];
    regionID = json['regionID'];
    companyCode = json['company'];
    sapStatus = json['sap_status'];
    slsOrg = json['slsOrg'];
    token = json['token'];
    totalReceipts = json['total_receipts'];
  }

  String? userID;
  String? groupID;
  String? branchLocation;
  String? username;
  String? email;
  String? phone;
  String? isActive;
  String? profileImageOriginal;
  String? profileImageCropped;
  String? sapEmp;
  String? isSuper;
  String? regionID;
  String? companyCode;
  String? sapStatus;
  String? slsOrg;
  String? token;
  int? totalReceipts;

  LoginResponse copyWith({
    String? userID,
    String? groupID,
    String? branchLocation,
    String? username,
    String? email,
    String? phone,
    String? isActive,
    String? profileImageOriginal,
    String? profileImageCropped,
    String? sapEmp,
    String? isSuper,
    String? regionID,
    String? companyCode,
    String? sapStatus,
    String? slsOrg,
  }) => LoginResponse(
    userID: userID ?? this.userID,
    groupID: groupID ?? this.groupID,
    branchLocation: branchLocation ?? this.branchLocation,
    username: username ?? this.username,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    isActive: isActive ?? this.isActive,
    profileImageOriginal: profileImageOriginal ?? this.profileImageOriginal,
    profileImageCropped: profileImageCropped ?? this.profileImageCropped,
    sapEmp: sapEmp ?? this.sapEmp,
    isSuper: isSuper ?? this.isSuper,
    regionID: regionID ?? this.regionID,
    companyCode: companyCode ?? this.companyCode,
    sapStatus: sapStatus ?? this.sapStatus,
    slsOrg: slsOrg ?? this.slsOrg,
  );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = userID;
    map['GroupID'] = groupID;
    map['branchLocation'] = branchLocation;
    map['name'] = username;
    map['email'] = email;
    map['phone'] = phone;
    map['IsActive'] = isActive;
    map['profileImageOriginal'] = profileImageOriginal;
    map['profileImageCropped'] = profileImageCropped;
    map['sap_emp'] = sapEmp;
    map['isSuper'] = isSuper;
    map['regionID'] = regionID;
    map['company'] = companyCode;
    map['sap_status'] = sapStatus;
    map['slsOrg'] = slsOrg;
    map['token'] = token;
    map['total_receipts'] = totalReceipts;
    return map;
  }
}




