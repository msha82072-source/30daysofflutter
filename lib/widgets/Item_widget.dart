import 'package:flutter/material.dart';
import 'package:flutter_catalog/json/model/catalog.dart';

class ItemWidget extends StatelessWidget {
  final Item item;

  const ItemWidget({super.key, required this.item});
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: () {
          print("${item.name} pressed");
        },
        hoverColor: Colors.purpleAccent,
        leading: Image.network(item.image),
        title: Text(item.name),
        subtitle: Text(item.desc),
        trailing: Text(
          "\$${item.price}",
          textScaleFactor: 1.5,
          style: TextStyle(
            color:Colors.purpleAccent,
            fontWeight: FontWeight.bold,
          ),),
      ),
    );
  }
}