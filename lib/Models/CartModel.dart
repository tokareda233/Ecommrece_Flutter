class Cartmodel {
  String message;
  bool status;
  List<dynamic>data;
 Cartmodel({required this.data,required this.message,required this.status});
 factory Cartmodel.fromJson(Map<String,dynamic>json){
  return Cartmodel(data: json["data"],message: json["message"],status: json["status"]);
 } 
}