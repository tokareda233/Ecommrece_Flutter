class Shoppingmodel {

  List<dynamic> data;
  Shoppingmodel({required this.data});
  factory Shoppingmodel.fromJson(Map<String,dynamic>json){
    return Shoppingmodel(data: json["data"]);
  }
}