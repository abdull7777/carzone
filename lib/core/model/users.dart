// class UserProfile {
//   String name;
//   String email;
//   String phone;
//
//   UserProfile({required this.name, required this.email, required this.phone});
//
//   UserProfile copyWith({String? name, String? email, String? phone}) {
//     return UserProfile(
//       name: name ?? this.name,
//       email: email ?? this.email,
//       phone: phone ?? this.phone,
//     );
//   }
//   Map<String,dynamic>creatHeaders(){
//     return {"Content-Type":"application/json"};
//   }
// }
class User {
  int? id;
  String? email;
  String? phone;
  String? name;
  String? image;
  String? accessToken;
  String? refreshToken;
  String? password;

  User(
      {this.id,

        this.email,
        this.phone,
        this.name,


        this.image,
        this.accessToken,
        this.refreshToken,
        this.password
      });

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];

    email = json['email'];
    password = json['password'];
    phone = json['phone'];
    name = json['name'];
    image = json['image'];
    accessToken = json['accessToken'];
    refreshToken = json['refreshToken'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['email'] = this.email;
    data['password'] = this.password;
    data['phone'] = this.phone;
    data['name'] = this.name;

    data['image'] = this.image;
    data['accessToken'] = this.accessToken;
    data['refreshToken'] = this.refreshToken;
    return data;
  }


  loginJSONN(){
    return{ "email":email,"password":password};

  }

  User copyWith({
    String? name,
    String? email,
    String? phone,
    int? id,           // 🚀 إضافة ID
    String? accessToken, // 🚀 إضافة accessToken
    String? refreshToken, // 🚀 إضافة refreshToken
    String? image,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      image: image ?? this.image,
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      password: this.password, // لا يجب تعديل كلمة السر بهذه الطريقة
    );
  }

  Map<String, dynamic> creatHeaders() {
    final Map<String, dynamic> headers = {
      "Content-Type": "application/json",
      "Accept": "application/json",
    };

    // التحقق مما إذا كان التوكن موجودًا وإضافته بالشكل الصحيح
    if (accessToken != null) {
      // ** الصيغة الصحيحة:** فصل المفتاح عن القيمة واستخدام String Interpolation
      headers["Authorization"] = "Bearer $accessToken";
    }

    return headers;
  }


}