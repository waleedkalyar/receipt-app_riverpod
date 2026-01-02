import 'package:data/src/responses/login_response.dart';
import 'package:domain/src/models/user_model.dart';

extension LoginResponseMapper on LoginResponse {
  UserModel toUserModel() {
    return UserModel(
      userId: userID ?? "",
      groupId: groupID ?? "",
      branchLocation: branchLocation ?? "",
      username: username ?? "",
      email: email ?? "",
      phone: phone ?? "",
      isActive: (isActive ?? "0") == "1",
      profileImageOriginal: profileImageOriginal ?? "",
      profileImageCropped: profileImageCropped ?? "",
      sapEmp: sapEmp ?? "",
      isSuper: (isSuper ?? "0") == "1",
      regionId: regionID ?? "",
      companyCode: companyCode ?? "",
      sapStatus: sapStatus ?? "",
      slsOrg: slsOrg ?? "",
      totalReceipts: totalReceipts ?? 0,
    );
  }
}
