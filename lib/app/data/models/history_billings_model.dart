import 'package:smart_ypac/app/data/models/installments_model.dart';

class HistoryBillings {
  int? idBilling;
  String? nameBilling;
  String? academicYear;
  String? paymentDate;
  int? totalBilling;
  Installments? installment;

  HistoryBillings({
    this.idBilling,
    this.nameBilling,
    this.academicYear,
    this.paymentDate,
    this.totalBilling,
    this.installment,
  });

  HistoryBillings.fromJson(Map<String, dynamic> json) {
    idBilling = json['id_billing'];
    nameBilling = json['name_billing'];
    academicYear = json['academic_year'];
    paymentDate = json['payment_date'];
    totalBilling = json['total_billing'];
    installment = json['installment'] != null
        ? Installments.fromJson(json['installment'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id_billing'] = idBilling;
    data['name_billing'] = nameBilling;
    data['academic_year'] = academicYear;
    data['payment_date'] = paymentDate;
    if (installment != null) {
      data['installment'] = installment!.toJson();
    }
    return data;
  }
}
