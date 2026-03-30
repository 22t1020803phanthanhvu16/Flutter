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
          "https://images.unsplash.com/photo-1769633178915-89b48169ffb5?q=80&w=1970&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    ),
  ];
}
