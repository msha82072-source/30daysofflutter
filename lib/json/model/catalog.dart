class CatalogModel{
static final products = [
  Item(
    id: 1,
    name: "iPhone 12 Pro",
    desc: "12th generation",
    price: 999,
    color: "#FFFFFF",
    image:  "https://store.storeimages.cdn-apple.com/4668/as-images.apple.com/is/iphone-12-pro-max-blue-hero",
  ),
];
}




class Item {
  final int id;
  final String name;
  final String desc;
  final num price;
  final String color;
  final String image;

  Item({
    required this.id,
    required this.name,
    required this.desc,
    required this.price,
    required this.color,
    required this.image,
  });
}




