class PaymentsModel {
  int? paymentId;
  int? amountPaid;
  int? toPay;
  String? paymentInformation;
  int? paymentStatus;
  String? paymentDate;
  String? transactionStatus;
  bool? isAlreadyCart = false;

  PaymentsModel({
    this.paymentId,
    this.amountPaid,
    this.toPay,
    this.paymentInformation,
    this.paymentStatus,
    this.paymentDate,
    this.isAlreadyCart,
    this.transactionStatus,
  });

  PaymentsModel.fromJson(Map<String, dynamic> json) {
    paymentId = json['payment_id'];
    amountPaid = json['amount_paid'];
    toPay = json['to_pay'];
    paymentInformation = json['payment_information'];
    paymentStatus = json['payment_status'];
    paymentDate = json['payment_date'];
    transactionStatus = json['payment_status_transaction'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['payment_id'] = paymentId;
    data['amount_paid'] = amountPaid;
    data['to_pay'] = toPay;
    data['payment_information'] = paymentInformation;
    data['payment_status'] = paymentStatus;
    data['payment_date'] = paymentDate;
    return data;
  }
}
