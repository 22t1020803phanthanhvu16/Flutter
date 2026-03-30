class Mylist {
  String? name;
  String? room;
  int? count;
  String? imageUrl;

  Mylist(this.name, this.room, this.count, this.imageUrl);

  // Danh sách dữ liệu mẫu
  static final List<Mylist> listMylist = [
    Mylist(
      "Khách sạn Sunrise",
      "E405",
      30,
      "https://images.unsplash.com/photo-1566073771259-6a8506099945",
    ),
    Mylist(
      "Khách sạn Ocean View",
      "E406",
      105,
      "https://images.unsplash.com/photo-1551882547-ff40c63fe5fa",
    ),
    Mylist(
      "Resort Paradise",
      "E407",
      48,
      "https://images.unsplash.com/photo-1582719508461-905c673771fd",
    ),
    Mylist(
      "Mountain Hotel",
      "E408",
      52,
      "https://images.unsplash.com/photo-1501117716987-c8e1ecb2101b",
    ),
    Mylist(
      "City Center Hotel",
      "E409",
      59,
      "https://images.unsplash.com/photo-1590490360182-c33d57733427",
    ),
  ];
}
