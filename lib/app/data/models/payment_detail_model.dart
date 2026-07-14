class PaymentDetails {
  String? channel;
  String? kodePayment;
  String? redirectUrl;
  String? notification;
  String? destinationBank;
  String? qrcodeUrl;

  PaymentDetails({
    this.channel,
    this.kodePayment,
    this.redirectUrl,
    this.notification,
    this.destinationBank,
    this.qrcodeUrl,
  });

  PaymentDetails.fromJson(Map<String, dynamic> json) {
    channel = json['channel'];
    kodePayment = json['payment_code'];
    redirectUrl = json['redirect_url'];
    notification = json['notification'];
    destinationBank = json['bank_tujuan'];
    qrcodeUrl = json['qrcode_url'];
  }
}
