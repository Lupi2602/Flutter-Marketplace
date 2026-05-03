import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class SearchPage extends StatefulWidget {
  final String keyword;

  const SearchPage({super.key, required this.keyword});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List<dynamic> searchResult = [];
  bool isLoading = true;

  Future<void> searchProduct() async {
    String url =
        "https://backend-mobile.lupitsani.my.id/searchproduct.php?search=${widget.keyword}";
        //url localhost
        //"http://10.0.3.2/server_shop_luthfi/searchproduct.php?search=${widget.keyword";


    try {
      var response = await http.get(Uri.parse(url));
      setState(() {
        searchResult = jsonDecode(response.body);
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    searchProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Search: "${widget.keyword}"',
          style: const TextStyle(fontSize: 16),
        ),
        backgroundColor: Colors.green.shade400,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : searchResult.isEmpty
              ? const Center(
                  child: Text(
                    "Product Not Found",
                    style: TextStyle(
                        fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 6,
                    crossAxisSpacing: 6,
                    childAspectRatio: 0.7,
                  ),
                  itemCount: searchResult.length,
                  itemBuilder: (context, index) {
                    final item = searchResult[index];

                    final image = item['images'] ?? '';
                    final name = item['name'] ?? '';
                    final price = item['price'] ?? '';
                    final promo = item['promo'] ?? '';

                    return Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Expanded(
                            flex: 3,
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(8),
                                  topRight: Radius.circular(8),
                                ),
                              ),
                              child: Image.network(
                                image,
                                fit: BoxFit.contain,
                                errorBuilder:
                                    (context, error, stackTrace) {
                                  return const Icon(
                                    Icons.image_not_supported,
                                    size: 60,
                                    color: Colors.grey,
                                  );
                                },
                              ),
                            ),
                          ),

                          // Nama Produk
                          Padding(
                            padding:
                                const EdgeInsets.fromLTRB(8, 6, 8, 2),
                            child: Text(
                              name,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),

                          Padding(
                            padding:
                                const EdgeInsets.fromLTRB(8, 0, 8, 6),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(
                                  "Rp $price",
                                  style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green),
                                ),
                                Row(
                                  children: <Widget>[
                                    const Icon(Icons.favorite,
                                        size: 13, color: Colors.red),
                                    const SizedBox(width: 3),
                                    Text(
                                      promo.toString(),
                                      style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.red),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
    );
  }
}
