import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl =
      // "https://backend-mobile.lupitsani.my.id";
      //url localhost
      "http://10.0.3.2/server_shop_luthfi";

  final String token;

  ApiService(this.token);

  Map<String, String> get _headers => {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      };

  Future<void> addToCart(int productId) async {
    final res = await http.post(
      Uri.parse("$baseUrl/cart/add_to_cart.php"),
      headers: _headers,
      body: jsonEncode({"product_id": productId}),
    );

    if (res.statusCode != 200) {
      throw Exception("HTTP ${res.statusCode}");
    }

    final body = jsonDecode(res.body);
    if (body['status'] != 'success') {
      throw Exception(body['message'] ?? 'Add to cart gagal');
    }
  }

  Future<List<dynamic>> getCart() async {
    final res = await http.get(
      Uri.parse("$baseUrl/cart/get_cart.php"),
      headers: _headers,
    );

    if (res.statusCode != 200) {
      throw Exception("HTTP ${res.statusCode}");
    }

    final body = jsonDecode(res.body);
    if (body['status'] != 'success') {
      throw Exception(body['message'] ?? 'Gagal mengambil cart');
    }

    return body['data'] as List<dynamic>;
  }

  Future<void> updateCartQty(int cartId, int qty) async {
    final res = await http.post(
      Uri.parse("$baseUrl/cart/update_qty.php"),
      headers: _headers,
      body: jsonEncode({
        "cart_id": cartId,
        "qty": qty,
      }),
    );

    if (res.statusCode != 200) {
      throw Exception("HTTP ${res.statusCode}");
    }

    final body = jsonDecode(res.body);
    if (body['status'] != 'success') {
      throw Exception(body['message'] ?? 'Update cart gagal');
    }
  }

  Future<void> deleteCartItem(int cartId) async {
    final res = await http.post(
      Uri.parse("$baseUrl/cart/delete_cart_item.php"),
      headers: _headers,
      body: jsonEncode({"cart_id": cartId}),
    );

    if (res.statusCode != 200) {
      throw Exception("HTTP ${res.statusCode}");
    }

    final body = jsonDecode(res.body);
    if (body['status'] != 'success') {
      throw Exception(body['message'] ?? 'Hapus item gagal');
    }
  }

  Future<String> checkout() async {
    final res = await http.post(
      Uri.parse("$baseUrl/checkout/checkout_midtrans.php"),
      headers: _headers,
    );

    if (res.statusCode != 200) {
      throw Exception("HTTP ${res.statusCode}");
    }

    final body = jsonDecode(res.body);
    if (!body.containsKey('snap_token')) {
      throw Exception("Snap token tidak ditemukan");
    }

    return body['snap_token'];
  }
}
