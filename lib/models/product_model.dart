// this model class responsible for the data of all products that comes from api,
// json data contains maps of key and value,
// so we need to transform that to class model to convert it to objects to deal with that
// here we have id, title, price, description, image, rating.

// but importat notice: rating here came in json data as a map also contains (rate, count)
// so we need to recive this data in another mpdel class his is a better approach

class ProductModel {
  final dynamic id;
  final String title;
  final double price;
  final String description;
  final String image;
  final RatingModel rating;
  final String category;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.rating,
    required this.category,
  });

  factory ProductModel.fromJson(jsonData) {
    // helper to parse numbers that might be int, double, or numeric string
    double parseDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is double) return value;
      if (value is int) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      if (value is num) return value.toDouble();
      return 0.0;
    }

    final ratingJson = (jsonData is Map) ? jsonData['rating'] : null;

    return ProductModel(
      id: jsonData != null && jsonData is Map ? jsonData['id'] : null,
      title: jsonData != null && jsonData is Map && jsonData['title'] != null
          ? jsonData['title'].toString()
          : '',
      price: parseDouble(jsonData != null && jsonData is Map ? jsonData['price'] : null),
      description: jsonData != null && jsonData is Map && jsonData['description'] != null
          ? jsonData['description'].toString()
          : '',
      image: jsonData != null && jsonData is Map && jsonData['image'] != null
          ? jsonData['image'].toString()
          : '',
      // if rating is missing or null, provide a default RatingModel
      rating: RatingModel.fromJson(ratingJson),
      category: jsonData != null && jsonData is Map && jsonData['category'] != null
          ? jsonData['category'].toString()
          : '',
    );
  }
}

// we can use this class model
// after we create it inside the base model(product model)

class RatingModel {
  final double rate;
  final int count;

  RatingModel({
    required this.rate,
    required this.count,
  });

  factory RatingModel.fromJson(jsonData) {
    // handle null or missing rating map
    if (jsonData == null) return RatingModel(rate: 0.0, count: 0);

    double parseRate(dynamic value) {
      if (value == null) return 0.0;
      if (value is double) return value;
      if (value is int) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      if (value is num) return value.toDouble();
      return 0.0;
    }

    int parseCount(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is double) return value.toInt();
      if (value is String) return int.tryParse(value) ?? (double.tryParse(value)?.toInt() ?? 0);
      if (value is num) return value.toInt();
      return 0;
    }

    return RatingModel(
      rate: parseRate(jsonData['rate']),
      count: parseCount(jsonData['count']),
    );
  }
}

// after we created the product model class we can now use 
//inside our get all producs model