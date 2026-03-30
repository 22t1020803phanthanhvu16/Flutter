class Classroom {
  String? name;
  String? room;
  int? count;

  Classroom(this.name, this.room, this.count);

  // ✅ List dữ liệu đặt trong model nhưng phải là static
  static final List<Classroom> listClassroom = [
    Classroom("LDDD - 123456", "E405", 30),
    Classroom("LDDD - 654321", "E406", 105),
    Classroom("LDDD - 112233", "E407", 28),
    Classroom("LDDD - 445566", "E408", 32),
    Classroom("LDDD - 778899", "E409", 59),
  ];
}
