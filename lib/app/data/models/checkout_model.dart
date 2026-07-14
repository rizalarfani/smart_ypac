class CheckoutModel {
  bool? status;
  String? message;
  String? orderId;
  String? transactionId;

  CheckoutModel(this.status, this.message, this.transactionId);

  CheckoutModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    orderId = json['order_id'];
    transactionId = json['transaction_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    data['order_id'] = orderId;
    return data;
  }
}
