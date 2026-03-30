class Mylist {
  String image;
  String name;
  String rating;
  String location;
  String price;

  Mylist({
    required this.image,
    required this.name,
    required this.rating,
    required this.location,
    required this.price,
  });
}

List<Mylist> hotelList = [
  Mylist(
    image: "assets/images/hotel1.jpg",
    name: "EMM Hotel Hue",
    rating: "9.1 - Tuyệt hảo",
    location: "Huế - Cách bạn 300m",
    price: "US\$38",
  ),
  Mylist(
    image: "assets/images/hotel2.jpg",
    name: "LittleBloom homestay",
    rating: "10 - Xuất sắc",
    location: "Thôn Trường Giang",
    price: "US\$15",
  ),
  Mylist(
    image: "assets/images/hotel3.jpg",
    name: "Mật Ong HOUSE",
    rating: "10 - Xuất sắc",
    location: "Huế - Cách bạn 350m",
    price: "US\$13",
  ),
];
