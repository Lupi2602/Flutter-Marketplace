import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'midtrans_webview.dart';

class CartPage extends StatefulWidget {
  final String token;
  const CartPage({super.key, required this.token});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<dynamic> items = [];
  bool loading = true;

  int get total {
    int sum = 0;
    for (final item in items) {
      sum +=
          int.parse(item['product_price'].toString()) *
          int.parse(item['qty'].toString());
    }
    return sum;
  }

  Future<void> loadCart() async {
    final api = ApiService(widget.token);
    final data = await api.getCart();
    if (!mounted) return;
    setState(() {
      items = data;
      loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    loadCart();
  }

  @override
  Widget build(BuildContext context) {
    final api = ApiService(widget.token);

    return Scaffold(
      appBar: AppBar(title: const Text("Keranjang")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : items.isEmpty
              ? const Center(child: Text("Keranjang kosong"))
              : Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final item = items[index];
                          final qty = int.parse(item['qty'].toString());

                          return ListTile(
                            leading: Image.network(
                              item['product_image'],
                              width: 50,
                              height: 50,
                            ),
                            title: Text(item['product_name']),
                            subtitle: Text(
                              "Rp ${item['product_price']} x $qty",
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // ➖
                                IconButton(
                                  icon: const Icon(Icons.remove),
                                  onPressed: () async {
                                    if (qty > 1) {
                                      await api.updateCartQty(
                                        item['cart_id'],
                                        qty - 1,
                                      );
                                    } else {
                                      await api.deleteCartItem(
                                        item['cart_id'],
                                      );
                                    }
                                    await loadCart();
                                  },
                                ),
                                Text("$qty"),
                                // ➕
                                IconButton(
                                  icon: const Icon(Icons.add),
                                  onPressed: () async {
                                    await api.updateCartQty(
                                      item['cart_id'],
                                      qty + 1,
                                    );
                                    await loadCart();
                                  },
                                ),
                                // 🗑️
                                IconButton(
                                  icon: const Icon(Icons.delete),
                                  onPressed: () async {
                                    await api.deleteCartItem(
                                      item['cart_id'],
                                    );
                                    await loadCart();
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        border: Border(top: BorderSide(color: Colors.grey)),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Total",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "Rp $total",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: () async {
                                final snapToken =
                                    await api.checkout();

                                if (!mounted) return;

                                final result =
                                    await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => MidtransWebView(
                                      snapToken: snapToken,
                                    ),
                                  ),
                                );

                                if (result == true) {
                                  await Future.delayed(
                                      const Duration(seconds: 1));
                                  await loadCart();
                                }
                              },
                              child: const Text(
                                "Checkout",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
    );
  }
}
