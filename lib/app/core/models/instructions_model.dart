class InstructionsModel {
  final List<String> messages;
  final String? field;

  InstructionsModel(this.messages, this.field);

  factory InstructionsModel.fromJson(Map<String, dynamic> json) {
    final messages = List.from(json['messages']).map<String>((e) => e).toList();
    return InstructionsModel(messages, json['field'] ?? '');
  }

  Map<String, dynamic> toJson() => {"messages": messages, "field": field};
}
