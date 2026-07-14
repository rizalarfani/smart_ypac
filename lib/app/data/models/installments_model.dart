class Installments {
  int? idInstallment;
  String? nameInstallment;
  int? totalBilling;

  Installments({this.idInstallment, this.nameInstallment, this.totalBilling});

  Installments.fromJson(Map<String, dynamic> json) {
    idInstallment = json['id_installment'];
    nameInstallment = json['name_installment'];
    totalBilling = json['total_billing'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id_installment'] = idInstallment;
    data['name_installment'] = nameInstallment;
    data['total_billing'] = totalBilling;
    return data;
  }
}
