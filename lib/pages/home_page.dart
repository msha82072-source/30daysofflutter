import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_catalog/utils/routes.dart';
import 'package:flutter_catalog/widgets/home_widgets/catalog_list.dart';
import 'package:flutter_catalog/widgets/home_widgets/catalog_header.dart';
import 'package:flutter_catalog/widgets/drawer.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:flutter_catalog/json/model/catalog.dart';
import 'package:flutter_catalog/widgets/theme.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    loadData();
  }

  loadData() async {
    await Future.delayed(Duration(seconds: 2));
    final catalogjson = await rootBundle.loadString("assets/files/catalog.json");

    final decodedData = jsonDecode(catalogjson);
    var productsData = decodedData["products"];

    CatalogModel.items = List.from(productsData)
        .map<Item>((item) => Item.fromMap(item))
        .toList();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton
      (onPressed: () => Navigator.pushNamed(context,MyRoutes.CartRoute),
      backgroundColor: Colors.blue,
      child: Icon(CupertinoIcons.cart)),
      appBar: AppBar(
        title: Center(
          child: Text(
            "Catalog App"
            ),
        ),
      ),
      backgroundColor: MyTheme.creamcolor,
      drawer: MyDrawer(),
      body: SafeArea(
        child: Container(
          padding: Vx.m32,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CatalogHeader(),
              if (CatalogModel.items.isNotEmpty)
                CatalogList().py16().expand()
              else
               CircularProgressIndicator(),
              
            ],
          ),
        ),
      ),
    );
  }
}



