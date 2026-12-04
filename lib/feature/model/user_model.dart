class UserModel {
  final String email;
  final String name;
  final String uid;
  final List fav;

  UserModel({required this.email, required this.name, required this.uid, required this.fav});

// toJson
Map<String,dynamic> tojson(){
  return{
    'email': email,
    'name': name,
    'uid': uid,
    'fav': fav,
  };
}

// fromJson
factory UserModel.fromJson(Map<String,dynamic> json){
  return UserModel(
    email: json['email'],
    name: json['name'],
    uid: json['uid'],
    fav : json['fav'],
  );
}

}