class ResponseModel {
  String? code;
  String? message;
  List<FieldError>? errors;

  ResponseModel({this.code, this.message, this.errors});

  factory ResponseModel.fromJson(Map<String, dynamic> json) {
    return ResponseModel(
      code: json['code']?.toString(),
      message: json['message']?.toString(),
      errors: json['errors'] != null
          ? List<FieldError>.from(
              (json['errors'] as List).map((e) => FieldError.fromJson(e)),
            )
          : null,
    );
  }
}

class FieldError {
  String? field;
  String? message;

  FieldError({this.field, this.message});

  factory FieldError.fromJson(Map<String, dynamic> json) {
    return FieldError(
      field: json['field']?.toString(),
      message: json['message']?.toString(),
    );
  }
}
