import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ShopifyService {
  static const String _storeUrl = 'https://bbq-holic.myshopify.com/api/2024-01/graphql.json';
  static const String _token = '51af5073b660c512ef99d7f102ec0138';

  static const String _productsQuery = '''
  {
    products(first: 20) {
      edges {
        node {
          id
          title
          description
          handle
          priceRange {
            minVariantPrice {
              amount
              currencyCode
            }
          }
          images(first: 1) {
            edges {
              node {
                url
              }
            }
          }
        }
      }
    }
  }
  ''';

  Future<List<Product>> fetchProducts() async {
    final response = await http.post(
      Uri.parse(_storeUrl),
      headers: {
        'Content-Type': 'application/json',
        'X-Shopify-Storefront-Access-Token': _token,
      },
      body: jsonEncode({'query': _productsQuery}),
    );

    if (response.statusCode != 200) {
      throw Exception('Error al cargar productos: ${response.statusCode}');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final edges = data['data']['products']['edges'] as List;
    return edges.map((e) => Product.fromJson(e['node'])).toList();
  }
}
