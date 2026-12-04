class BagModel {
  final String image;
  final String title;
  final String bagType;
  final String url;
  final String id;

  BagModel(
    {
    required this.image,
    required this.title,
    required this.bagType,
    required this.url, required this.id,
  });

// toJson
Map<String, dynamic> toJson(){
  return{
    'image':image,
    'title': title,
    'bagType': bagType,
    'url': url,
    'id' : id,
  };
}

// fromJson
factory BagModel.fromJson(Map<String, dynamic> json){
  return BagModel(
    image: json['image'],
    title: json['title'],
    bagType: json['bagType'],
    url: json['url'],
    id : json['id'],
  );
}
}