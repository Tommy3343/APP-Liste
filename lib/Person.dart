import 'dart:convert';

class Person {
  String vorname;
  String nachname;
  int alter;
  String email;
  String imageUrl;

  Person({required this.vorname, required this.nachname, required this.alter,required this.email, required this.imageUrl});

  String toJSON() {
    Map<String, dynamic> map = Map<String, dynamic>();

    map["vorname"] = vorname;
    map["nachname"] = nachname;
    map["email"] = email;
    map["alter"] = alter;
    map["imageUrl"] = imageUrl;

    return jsonEncode(map);
  }

  static Person fromJSON(String json) {
    Map<String, dynamic> map = jsonDecode(json);
    return Person(
      vorname: map["vorname"],
      nachname: map["nachname"],
      email: map["email"],
      alter: map["alter"],
      imageUrl: map["imageUrl"],
    );
  }
}
