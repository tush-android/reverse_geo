class userModel {
  int? id;
  String? name;
  int? age;

  userModel({this.id, this.name, this.age});
  Map<String, dynamic> toMap() {
    var map = <String, dynamic>{
      'name': name,
      'age': age,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  factory userModel.fromMap(Map<String, dynamic> m) {
    return userModel(
      id: m['id'],
      name: m['name'],
      age: m['age'],
    );
  }
}
