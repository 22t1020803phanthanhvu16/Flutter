class Mylist {
  final String name;
  final String location; // Huế · Cách bạn 300m
  final double rating; // 9.1 / 10
  final double price; // 38
  final String image;

  // ✅ phần bạn yêu cầu
  final String roomInfo; // "1 phòng khách sạn: 1 giường đôi\nhoặc 2 giường đơn"
  final String taxInfo; // "Đã bao gồm thuế và phí"

  const Mylist({
    required this.name,
    required this.location,
    required this.rating,
    required this.price,
    required this.image,
    required this.roomInfo,
    required this.taxInfo,
  });

  static const List<Mylist> listMylist = [
    Mylist(
      name: "ÊMM Hotel Hue",
      location: "Huế · Cách bạn 300m",
      rating: 9.1,
      price: 38,
      image:
          "https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&w=1200&q=60",
      roomInfo: "1 phòng khách sạn: 1 giường đôi\nhoặc 2 giường đơn",
      taxInfo: "Đã bao gồm thuế và phí",
    ),
    Mylist(
      name: "LittleBloom homestay",
      location: "Thôn Trường Giang · 300m",
      rating: 10,
      price: 15,
      image:
          "https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=1200&q=60",
      roomInfo: "1 phòng riêng: 1 giường",
      taxInfo: "Đã bao gồm thuế và phí",
    ),
    Mylist(
      name: "Mật Ong HOUSE",
      location: "Huế · 350m",
      rating: 10,
      price: 13,
      image:
          "https://images.unsplash.com/photo-1769633178915-89b48169ffb5?q=80&w=1970&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      roomInfo: "1 phòng riêng: 1 giường",
      taxInfo: "Đã bao gồm thuế và phí",
    ),
        Mylist(
      name: "white villa homestay",
      location: "Huế · Cách bạn 500m",
      rating: 9.1,
      price: 38,
      image:
          "https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&w=1200&q=60",
      roomInfo: "1 phòng khách sạn: 1 giường đôi\nhoặc 2 giường đơn",
      taxInfo: "Đã bao gồm thuế và phí",
    ),
        Mylist(
      name: "huế sky hotel",
      location: "Huế · Cách bạn 400m",
      rating: 9.1,
      price: 38,
      image:
          "https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&w=1200&q=60",
      roomInfo: "1 phòng khách sạn: 1 giường đôi\nhoặc 2 giường đơn",
      taxInfo: "Đã bao gồm thuế và phí",
    ),    Mylist(
      name: "inn hotel hue",
      location: "Huế · Cách bạn 300m",
      rating: 9.1,
      price: 38,
      image:
          "https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&w=1200&q=60",
      roomInfo: "1 phòng khách sạn: 1 giường đôi\nhoặc 2 giường đơn",
      taxInfo: "Đã bao gồm thuế và phí",
    ),
  ];
}
