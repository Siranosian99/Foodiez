class UserModel {
  final String uName;
  final String uid;
  final String phone;
  final String? email;
  final String password;
  final String uToken;

  UserModel(
      { required this.uName,
        required this.uid,
      required this.email,
      required this.password,
      required this.phone,
      required this.uToken});

  Map toMap(UserModel user) {
    var data = Map<String, dynamic>();
    data['uName']=user.uName;
    data['uid'] = user.uid;
    data['email'] = user.email;
    data['phone'] = user.phone;
    data['password'] = user.password;
    data['uToken']=user.uToken;
    return data;
  }

  factory UserModel.fromMap(Map<dynamic, dynamic> mapData) {
    return UserModel(
      uToken: mapData['uToken'],
      uid: mapData['uid'],
      email: mapData['email'],
      phone: mapData['phone'],
      password: mapData['password'], uName: mapData['uName'],
    );
  }
}
