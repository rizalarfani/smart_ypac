class MethodChannel {
  String? name;
  String? type;
  String? logo;

  MethodChannel({
    this.name,
    this.type,
    this.logo,
  });

  MethodChannel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    type = json['type_pembayaran'];
    logo = json['logo'];
  }
}
