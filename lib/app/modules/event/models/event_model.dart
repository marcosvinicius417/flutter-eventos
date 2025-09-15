class EventModel {
  String? id;
  String? title;
  String? date;
  String? location;
  String? description;
  String? status;
  String? category;
  String? price;

  EventModel({
    this.id,
    this.title,
    this.date,
    this.location,
    this.description,
    this.status,
    this.category,
    this.price,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: json['id']?.toString(),
      title: json['title']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      location: json['location']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      status: json['status']?.toString() ?? 'Ativo',
      category: json['category']?.toString() ?? '',
      price: json['price']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'date': date,
      'location': location,
      'description': description,
      'status': status,
      'category': category,
      'price': price,
    };
  }
}
