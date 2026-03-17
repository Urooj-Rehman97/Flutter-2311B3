class UserModel {
  final String Uid;
  final String UserName;
  final String UserEmail;
  final String UserPassword;
  final bool isAdmin;

  UserModel({
    required this.Uid,
    required this.UserName,
    required this.UserEmail,
    required this.UserPassword,
    required this.isAdmin,
  });

  Map<String, dynamic> toMap() {
    return {
      "UId": this.Uid,
      "UserName": this.UserName,
      "UserEmail": this.UserEmail,
      "UserPassword": this.UserPassword,
      "isAdmin": this.isAdmin,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> json) {
    return UserModel(
      Uid: json["UId"],
      UserName: json["UserName"],
      UserEmail: json["UserEmail"],
      UserPassword: json["UserPassword"],
      isAdmin: json["IsAdmin"],
    );
  }
}
