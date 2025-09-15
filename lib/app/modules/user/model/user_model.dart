class UserModel {
  String? id;
  String? name;
  String? email;
  String? phone;
  String? token;
  String? birthDate;
  List<String>? registeredEvents;

  UserModel({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.token,
    this.birthDate,
    this.registeredEvents,
  });

  void fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    token = json['token'];
    birthDate = json['birthDate'];
    registeredEvents = json['registeredEvents'] != null
        ? List<String>.from(json['registeredEvents'])
        : [];
  }

  void setId(String value) => id = value;
  void setName(String value) => name = value;
  void setEmail(String value) => email = value;
  void setPhone(String value) => phone = value;
  void setToken(String value) => token = value;
  void setBirthDate(String value) => birthDate = value;
  void setRegisteredEvents(List<String> events) => registeredEvents = events;

  void clear() {
    id = null;
    name = null;
    email = null;
    phone = null;
    token = null;
    birthDate = null;
    registeredEvents = [];
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'phone': phone,
    'token': token,
    'birthDate': birthDate,
    'registeredEvents': registeredEvents ?? [],
  };
}
