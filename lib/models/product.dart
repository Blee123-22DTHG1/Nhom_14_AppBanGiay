import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  final String id;
  final String name;
  final String category;
  final String? subcategory;
  final double price;
  final double? oldPrice;
  final String currency;
  final String description;
  final List<String> images;
  final String primaryImage;
  final String? brand;
  final String? sku;
  final int stock;
  final bool isActive;
  final bool isFeatured;
  final bool isOnSale;
  final double rating;
  final int reviewCount;
  final List<String> tags;
  final Map<String, dynamic> specifications;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    this.subcategory,
    required this.price,
    this.oldPrice,
    this.currency = 'VND',
    required this.images,
    required this.primaryImage,
    required this.description,
    this.brand,
    this.sku,
    this.stock = 0,
    this.isActive = true,
    this.isFeatured = false,
    this.isOnSale = false,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.tags = const [],
    this.specifications = const {},
    this.createdAt,
    this.updatedAt,
  });

  // Tạo sản phẩm từ tài liệu Firestore
  factory Product.fromFirestore(Map<String, dynamic> data, String id) {
    return Product(
      id: id,
      name: data['name'] ?? '',
      category: data['category'] ?? '',
      subcategory: data['subcategory'] ?? '',
      price: (data['price'] ?? 0.0).toDouble(),
      oldPrice: data['oldPrice']?.toDouble(),
      currency: data['currency'] ?? 'VND',
      images: List<String>.from(data['images'] ?? []),
      primaryImage: data['primaryImage'] ?? data['images']?[0] ?? '',
      description: data['description'] ?? '',
      brand: data['brand'],
      sku: data['sku'],
      stock: data['stock'] ?? 0,
      isActive: data['isActive'] ?? true,
      isFeatured: data['isFeatured'] ?? false,
      isOnSale: data['isOnSale'] ?? false,
      rating: (data['rating'] ?? 0.0).toDouble(),
      reviewCount: data['reviewCount'] ?? 0,
      tags: List<String>.from(data['tags'] ?? []),
      specifications: Map<String, dynamic>.from(data['specifications'] ?? {}),
      createdAt: data['createdAt']?.toDate(),
      updatedAt: data['updatedAt']?.toDate(),
    );
  }

  // Chuyển đổi sản phẩm thành tài liệu Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'category': category,
      'subcategory': subcategory,
      'price': price,
      'oldPrice': oldPrice,
      'currency': currency,
      'images': images,
      'primaryImage': primaryImage,
      'brand': brand,
      'sku': sku,
      'stock': stock,
      'isActive': isActive,
      'isFeatured': isFeatured,
      'isOnSale': isOnSale,
      'rating': rating,
      'reviewCount': reviewCount,
      'tags': tags,
      'specifications': specifications,
      'description': description,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  // Getter tương thích ngược cho imageUrl
  String get imageUrl => primaryImage;

  // Kiểm tra sản phẩm có giảm giá không
  bool get hasDiscount => oldPrice != null && oldPrice! > price;

  // Tính phần trăm giảm giá
  int get discountPercentage {
    if (!hasDiscount) return 0;
    return (((oldPrice! - price) / oldPrice!) * 100).round();
  }

  // Kiểm tra sản phẩm còn hàng không
  bool get isInStock => stock > 0;

  // Lấy giá cũ đã định dạng
  String? get formattedOldPrice =>
      oldPrice != null ? '\$\${oldPrice!.toStringAsFixed(2)}' : null;
}

// Dữ liệu mẫu cũ để tương thích ngược
final List<Product> products = [
  const Product(
    id: 'dummy-1',
    name: 'Giày',
    category: 'Giày dép',
    price: 69.00,
    oldPrice: 189.00,
    images: ['assets/images/shoe.jpg'],
    primaryImage: 'assets/images/shoe.jpg',
    description: 'Đây là mô tả của sản phẩm 1',
  ),
  const Product(
    id: 'dummy-2',
    name: 'Laptop',
    category: 'Điện tử',
    price: 88.00,
    oldPrice: 150.00,
    images: ['assets/images/laptop.jpg'],
    primaryImage: 'assets/images/laptop.jpg',
    description: 'Đây là mô tả của sản phẩm 2',
  ),
  const Product(
    id: 'dummy-3',
    name: 'Giày Jordan',
    category: 'Giày dép',
    price: 129.00,
    images: ['assets/images/shoe2.jpg'],
    primaryImage: 'assets/images/shoe2.jpg',
    description: 'Đây là mô tả của sản phẩm 3',
  ),
  const Product(
    id: 'dummy-4',
    name: 'Giày Puma',
    category: 'Giày dép',
    price: 99.00,
    images: ['assets/images/shoes2.jpg'],
    primaryImage: 'assets/images/shoes2.jpg',
    description: 'Đây là mô tả của sản phẩm 4',
  ),
];
