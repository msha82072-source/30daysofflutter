import 'package:flutter/material.dart';
import 'package:flutter_catalog/utils/routes.dart';
import 'package:flutter_catalog/widgets/theme.dart';
import 'package:velocity_x/velocity_x.dart';

import 'package:flutter_catalog/json/model/catalog.dart';

class HomeDetailsPage extends StatelessWidget {
  final Item catalog;
  const HomeDetailsPage({
    Key? key,
    required this.catalog,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      backgroundColor: Colors.transparent),
      bottomNavigationBar: Container(
                     color: Colors.white,
                    child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      "\$${catalog.price}".text.bold.xl4.red900.make(),
        
                      Padding(
                        padding: const EdgeInsets.only(right: 16),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: MyTheme.darkblueishColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                            padding: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                          ),
                          onPressed: () {Navigator.pushNamed(context, MyRoutes.SettingPage);},
                          child: "Add To Cart".text.bold.color(Colors.white).make(),
                        ).wh(130, 50),
                      ),
                    ],
                  ).p32(),
      ),
     body: SafeArea(
      bottom: false,
  child: LayoutBuilder(
    builder: (context, constraints) {
      return SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.maxHeight,
          ),
          child: Column(
            children: [
              Hero(
                tag: Key(catalog.id.toString()),
                child: Image.network(catalog.image),
              ).h48(context),

              VxArc(
                  height: 30.0,
                  edge: VxEdge.top,
                  arcType: VxArcType.convey, // top convex curve
                   child: Container(
                     width: double.infinity,
                     height: 300,
                     color: Colors.white,
                     
                     child: Column(
                      children: [
                      
                         catalog.name.text.bold.xl4.color(MyTheme.darkblueishColor).make(),
                         catalog.desc.text.xl.textStyle(context.captionStyle).make(),
                         10.heightBox,
                         " dolor aliquyam sadipscing justo labore ut accusam. Ipsum invidunt labore clita sed sed, erat sadipscing est et ea ea est, sanctus est amet sit."
                         .text
                         .textStyle(context.captionStyle)
                         .make().p16()

                      ],
                     ).p64()
                ),
              ),

            ],
          ),
        ),
      );
    },
  ),
),

    );
  }
}
