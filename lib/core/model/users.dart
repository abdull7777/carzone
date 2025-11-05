class UserProfile {
  String name;
  String email;
  String phone;

  UserProfile({required this.name, required this.email, required this.phone});

  UserProfile copyWith({String? name, String? email, String? phone}) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
    );
  }
  Map<String,dynamic>creatHeaders(){
    return {"Content-Type":"application/json"};
  }
}
class User {
  int? id;
  String? username;
  String? email;
  String? phone;
  String? name;
  String? lastName;
  String? gender;
  String? image;
  String? accessToken;
  String? refreshToken;
  String? password;

  User(
      {this.id,
        this.username,
        this.email,
        this.phone,
        this.name,
        this.lastName,
        this.gender,
        this.image,
        this.accessToken,
        this.refreshToken,
        this.password
      });

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    email = json['email'];
    password = json['password'];
    phone = json['phone'];
    name = json['name'];
    lastName = json['lastName'];
    gender = json['gender'];
    image = json['image'];
    accessToken = json['accessToken'];
    refreshToken = json['refreshToken'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['username'] = this.username;
    data['email'] = this.email;
    data['password'] = this.password;
    data['phone'] = this.phone;
    data['name'] = this.name;
    data['lastName'] = this.lastName;
    data['gender'] = this.gender;
    data['image'] = this.image;
    data['accessToken'] = this.accessToken;
    data['refreshToken'] = this.refreshToken;
    return data;
  }


  loginJSONN(){
    return{ "email":email,"password":password};

  }


  Map<String, dynamic> creatHeaders() {
    return {
      "Content-Type": "application/json", // الفاصلة مفقودة هنا
      "Accept": "application/json",
    };
  }


}