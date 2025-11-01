import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreDataSeeder {
  /// Tạo mới dữ liệu sản phẩm giày trong Firestore
  static Future<void> createNewFootwearData() async {
    final firestore = FirebaseFirestore.instance;
    final productsCollection = firestore.collection('products');

    print('🧹 Đang xóa toàn bộ sản phẩm Footwear cũ...');
    final oldDocs = await productsCollection
        .where('category', isEqualTo: 'Footwear')
        .get();

    for (final doc in oldDocs.docs) {
      await productsCollection.doc(doc.id).delete();
    }
    print('✅ Đã xóa ${oldDocs.size} sản phẩm cũ.');

    // 🔹 Danh sách giày mới muốn thêm
    final newShoes = [
      {
        'name': 'Nike Air Max 270',
        'category': 'Footwear',
        'price': 145.0,
        'oldPrice': 189.0,
        'currency': 'USD',
        'images': [
          'https://firebasestorage.googleapis.com/v0/b/<your-project-id>.appspot.com/o/shoes%2Fnike270.jpg?alt=media',
        ],
        'primaryImage':
            'https://firebasestorage.googleapis.com/v0/b/<your-project-id>.appspot.com/o/shoes%2Fnike270.jpg?alt=media',
        'description':
            'Nike Air Max 270 - phong cách năng động, êm ái cả ngày.',
        'brand': 'Nike',
        'stock': 15,
        'isOnSale': true,
        'rating': 4.8,
        'reviewCount': 250,
        'tags': ['sport', 'men', 'sneakers'],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Adidas Ultraboost 22',
        'category': 'Footwear',
        'price': 160.0,
        'oldPrice': 190.0,
        'currency': 'USD',
        'images': [
          'https://firebasestorage.googleapis.com/v0/b/<your-project-id>.appspot.com/o/shoes%2Fultraboost22.jpg?alt=media',
        ],
        'primaryImage':
            'https://firebasestorage.googleapis.com/v0/b/<your-project-id>.appspot.com/o/shoes%2Fultraboost22.jpg?alt=media',
        'description':
            'Adidas Ultraboost 22 - hỗ trợ tối đa cho từng bước chạy.',
        'brand': 'Adidas',
        'stock': 20,
        'isOnSale': false,
        'rating': 4.9,
        'reviewCount': 310,
        'tags': ['running', 'unisex'],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Puma RS-X',
        'category': 'Footwear',
        'price': 110.0,
        'currency': 'USD',
        'images': [
          'https://firebasestorage.googleapis.com/v0/b/<your-project-id>.appspot.com/o/shoes%2Fpumarsx.jpg?alt=media',
        ],
        'primaryImage':
            'https://firebasestorage.googleapis.com/v0/b/<your-project-id>.appspot.com/o/shoes%2Fpumarsx.jpg?alt=media',
        'description': 'Puma RS-X - thiết kế táo bạo, trẻ trung và hiện đại.',
        'brand': 'Puma',
        'stock': 10,
        'rating': 4.5,
        'reviewCount': 180,
        'tags': ['lifestyle', 'fashion', 'men'],
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
    ];

    print('🚀 Đang thêm ${newShoes.length} sản phẩm Footwear mới...');
    for (final shoe in newShoes) {
      await productsCollection.add(shoe);
      print('✅ Đã thêm: ${shoe['name']}');
    }

    print('🎉 Hoàn tất tạo mới ${newShoes.length} sản phẩm Footwear!');
  }
}
