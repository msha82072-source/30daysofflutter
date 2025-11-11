class Item {
  final String id;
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
final products = [
  Item(
    id: '1',
    name: "iPhone 12 Pro",
    desc: "12th generation",
    price: 220899,
    color: "#FFFFFF",
    image: "https://fdn2.gsmarena.com/vv/pics/apple/apple-iphone-12-pro-1.jpg",
  ),
];


