
class RestaurantModel {
  List<Restaurant> restaurants;

  RestaurantModel({
    required this.restaurants,
  });

  factory RestaurantModel.fromJson(Map<String, dynamic> json) => RestaurantModel(
    restaurants: List<Restaurant>.from(
        (json["restaurants"] as List<dynamic>? ?? []).map((x) => Restaurant.fromJson(x))
    ),
  );

  Map<String, dynamic> toJson() => {
    "restaurants": List<dynamic>.from(restaurants.map((x) => x.toJson())),
  };
}

class Restaurant {
  String name;
  String image;
  double rating;
  String cuisine;
  String city;
  String phone;
  String address;
  List<Meal> meals;

  Restaurant({
    required this.name,
    required this.image,
    required this.rating,
    required this.cuisine,
    required this.city,
    required this.phone,
    required this.address,
    required this.meals,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) => Restaurant(
    name: json["name"]?.toString() ?? 'No Name',
    image: json["image"]?.toString() ?? '',
    rating: (json["rating"] as num?)?.toDouble() ?? 0.0,
    cuisine: json["cuisine"]?.toString() ?? 'Unknown',
    city: json["city"]?.toString() ?? 'Unknown City',
    phone: json["phone"]?.toString() ?? 'No Phone',
    address: json["address"]?.toString() ?? 'No Address',
    meals: List<Meal>.from(
        (json["meals"] as List<dynamic>? ?? []).map((x) => Meal.fromJson(x))
    ),
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "image": image,
    "rating": rating,
    "cuisine": cuisine,
    "city": city,
    "phone": phone,
    "address": address,
    "meals": List<dynamic>.from(meals.map((x) => x.toJson())),
  };
}

class Meal {
  String name;
  int price;
  String image;
  String description;

  Meal({
    required this.name,
    required this.price,
    required this.image,
    required this.description,
  });

  factory Meal.fromJson(Map<String, dynamic> json) => Meal(
    name: json["name"]?.toString() ?? 'Unnamed Meal',
    price: (json["price"] as int?) ?? 0,
    image: json["image"]?.toString() ?? '',
    description: json["description"]?.toString() ?? 'No description available',
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "price": price,
    "image": image,
    "description": description,
  };
}