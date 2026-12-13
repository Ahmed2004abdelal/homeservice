class ServiceModel {
  const ServiceModel({
    required this.title,
    required this.imagePath,
    required this.rating,
    required this.reviews,
    required this.price,
    required this.oldPrice,
    required this.providerName,
    required this.providerImagePath,
  });

  final String title;
  final String imagePath;
  final int rating;
  final int reviews;
  final int price;
  final int oldPrice;
  final String providerName;
  final String providerImagePath;
}
