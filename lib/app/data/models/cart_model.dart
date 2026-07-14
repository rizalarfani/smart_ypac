class CartModel {
  int? id;
  int? paymentId;
  int? billingId;
  String? userId;
  String? billingName;
  int? installment;
  int? nominal;

  CartModel({
    required this.id,
    required this.paymentId,
    required this.billingId,
    required this.userId,
    required this.billingName,
    required this.installment,
    required this.nominal,
  });

  CartModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    paymentId = json['payment_id'];
    billingId = json['billing_id'];
    userId = json['user_id'];
    billingName = json['billing_name'];
    installment = json['installment'];
    nominal = json['nominal'];
  }
}
