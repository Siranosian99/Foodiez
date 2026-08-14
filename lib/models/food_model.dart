class FoodModel {
  final String foodId;
  final String description;
  final String discount;
  final String image;
  final String menuId;
  final String name;
  final String price;
  final String keys;
  int count;

  FoodModel(
      {required this.foodId,
        required this.description,
      required this.discount,
      required this.image,
      required this.menuId,
      required this.name,
      required this.price,
      required this.keys,
       this.count=0});

  Map toMap(FoodModel food) {
    var data = <String, dynamic>{};
    data['foodId'] = food.foodId;
    data['description'] = food.description;
    data['discount'] = food.discount;
    data['image'] = food.image;
    data['menuId'] = food.menuId;
    data['name'] = food.name;
    data['price'] = food.price;
    data['keys'] = food.keys;
    data['count'] = food.count;
    return data;
  }

  factory FoodModel.fromMap(Map<String, dynamic> mapData) {
    return FoodModel(
      foodId: mapData['foodId']?.toString() ?? '',
      description: mapData['description']?.toString() ?? '',
      discount: mapData['discount']?.toString() ?? '',
      image: mapData['image']?.toString() ?? '',
      menuId: mapData['menuId']?.toString() ?? '',
      name: mapData['name']?.toString() ?? '',
      price: mapData['price']?.toString() ?? '',
      keys: mapData['keys']?.toString() ?? '',
      count: mapData['count'] ?? 0,
    );
  }

  @override
  String toString() {
    return 'name: $name, price: $price, menuId: $menuId, keys: $keys, description: $description, discount: $discount, image: $image ,count: $count';
  }
}
