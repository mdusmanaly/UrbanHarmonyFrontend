import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_product_card/flutter_product_card.dart';
import 'package:urban_harmony/screens/details_screen.dart';
import 'package:urban_harmony/sharedPreference.dart';
import 'package:http/http.dart' as http;
import 'dart:ui' as ui;

class ProductListing extends StatefulWidget {
  const ProductListing({super.key});

  @override
  State<ProductListing> createState() => _ProductListingState();
}

class _ProductListingState extends State<ProductListing> {
  late List<Map<String, dynamic>> products;
  String stringResponse = "";
  Map mapResponse = {};
  @override
  void initState() {
    getProducts();
    super.initState();
  }

  Future getProducts() async {
    final token = Storage().getToken().toString();
    http.Response response;
    final uri = Uri.parse("http://localhost:3000/api/product?limit=${0}");
    response =
        await http.get(uri, headers: {"Authorization": 'Bearer ${token}'});
    print(response);
    setState(() {
      if (response.statusCode == 200) {
        mapResponse = json.decode(response.body);
      }
    });
    // return response;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        child: Scaffold(
      appBar: AppBar(),
      body: mapResponse['message'] == null
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: EdgeInsets.fromLTRB(0, 1, 0, 1),
              child: SingleChildScrollView(
                child: Center(
                  child: Wrap(
                      direction: Axis.horizontal,
                      children:
                          List.generate(mapResponse['message'].length, (index) {
                        final item = mapResponse['message'][index];
                        return ProductCard(
                          imageUrl:
                              "http://localhost:3000/assets/images/${item['image'][0]}",
                          categoryName: item['category']['categoryName'],
                          productName: item['title'],
                          price: item['price'],
                          isAvailable: true,
                          onTap: () {
                            Navigator.pushNamed(context,
                            '/details',
                            arguments: item
                                );
                          },
                        );
                      })),
                ),
              ),
            ),
    ));
  }
}
