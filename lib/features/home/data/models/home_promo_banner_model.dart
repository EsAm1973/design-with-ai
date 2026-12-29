class HomePromoBannerModel {
  const HomePromoBannerModel({
    required this.id,
    required this.imagePath,
    this.cacheWidth = 686,
    this.cacheHeight = 378,
  });

  final String id;
  final String imagePath;
  final int cacheWidth;
  final int cacheHeight;
}
