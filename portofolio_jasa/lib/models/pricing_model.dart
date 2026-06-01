class PricingModel {
  final String title;
  final String price;
  final List<String> features;
  final bool popular;

  PricingModel({
    required this.title,
    required this.price,
    required this.features,
    this.popular = false,
  });
}