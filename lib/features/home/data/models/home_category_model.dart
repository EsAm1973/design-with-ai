enum HomeCategoryType { beauty, fashion, kids, mens, womens, gifts }

class HomeCategoryModel {
  const HomeCategoryModel({
    required this.id,
    required this.type,
    required this.imagePath,
    this.cacheSize = 168,
  });

  final String id;
  final HomeCategoryType type;
  final String imagePath;
  final int cacheSize;
}
