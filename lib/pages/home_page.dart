import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:flutter_catalog/json/model/catalog.dart';
import 'package:flutter_catalog/widgets/Item_widget.dart';
import 'package:flutter_catalog/widgets/drawer.dart';
import 'package:flutter/services.dart';
// day 11 we learn about context , constraints

class HomePage extends StatefulWidget {


  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
 @override
  void initState() {
    // TODO: implement initState
    super.initState();
    LoadData();
  }
  LoadData()async{
    await Future.delayed(Duration(seconds: 2));
   final catalogjson = await rootBundle.loadString("assets/files/catalog.json");
   final decodedData =jsonDecode(catalogjson);
   var productsData =decodedData["products"];

   CatalogModel.items = List.from(productsData)
   .map<Item>((item) =>Item.fromMap(item))
   .toList();
   setState(() {
     
   });
   
    
  }

  @override
  Widget build(BuildContext context) {
    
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
        padding: const EdgeInsets.all(16.0),
        child: (CatalogModel.items != null && CatalogModel.items.isNotEmpty) ? 
       GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16
          ),
        itemBuilder: (context,index){
          final Item = CatalogModel.items[index];
          return Card(
            
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)
              ),

            child: GridTile(
              header: Container(
                child: Text(Item.name,
                style:TextStyle(color: Colors.white),
                ),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color:Colors.deepPurple,

                ),
                ),
              child: Image.network(Item.image,
              ),
              footer:Container(
                child: Text(Item.price.toString(),
                style:TextStyle(color: Colors.white),
                ),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color:Color.fromARGB(255, 48, 41, 60),

                ),
                ),
              ),
              );
        },
        itemCount: CatalogModel.items.length,
        )
        : Center(
          child: CircularProgressIndicator(),
        ),
      ),
      
     
      drawer:MyDrawer(),
    );
  }
}
