import 'package:flutter/material.dart';
import 'package:flutter_catalog/json/model/catalog.dart';
import 'package:flutter_catalog/widgets/Item_widget.dart';
import 'package:flutter_catalog/widgets/drawer.dart';
// day 11 we learn about context , constraints

class HomePage extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    final dummylist = List.generate(50, (index) => CatalogModel.products[0]);
    return Scaffold(
      appBar: AppBar(
       
        title: Center(
          child: Text("Catalog App",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
         ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView.builder(
          itemCount: dummylist.length,
          itemBuilder: (context, index) {
            final product = dummylist[index];
            return ItemWidget(
        item: dummylist[index]);
          },
        ),
      ),
      drawer:MyDrawer(),
    );
  }
}
