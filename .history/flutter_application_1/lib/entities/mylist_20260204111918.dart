class mylist {
  String name;
  String location;
  double rating;
  double price;
  String image;

  mylist({
    required this.name,
    required this.location,
    required this.rating,
    required this.price,
    required this.image,
  });

  static List<mylist> listMylist = [
    mylist(
      name: "ÊMM Hotel Hue",
      location: "Huế · Cách bạn 300m",
      rating: 9.1,
      price: 38,
      image:
          "https://images.unsplash.com/photo-1542314831-068cd1dbfeeb",
    ),
    mylist(
      name: "LittleBloom homestay",
      location: "Thôn Trường Giang · 300m",
      rating: 10,
      price: 15,
      image:
          "https://images.unsplash.com/photo-1522708323590-d24dbb6b0267",
    ),
    mylist(
      name: "Mật Ong HOUSE",
      location: "Huế · 350m",
      rating: 10,
      price: 13,
      image:
          "https://images.unsplash.com/photo-1560067174-8943bdcfb0de",
    ),
  ];
}
