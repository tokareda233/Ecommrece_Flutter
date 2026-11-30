class AuthModel {
String message;
bool status;

AuthModel({required this.status,required this.message, });

factory AuthModel.fromJson(Map<String,dynamic>json){
  return AuthModel(status: json["status"],message: json["message"],);
}



}