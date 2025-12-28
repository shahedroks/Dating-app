import 'package:tutoke_app/enums/sign_up_method_enum.dart';

class AuthRequestModel {
  String? idToken;
  SignUpMethod? service;

  AuthRequestModel({this.idToken, this.service});

  Map<String, dynamic> toJson() => {
        'idToken': idToken,
        'service': service.toString().split('.').last,
      };
}
