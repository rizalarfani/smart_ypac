import 'package:smart_ypac/app/data/models/installments_model.dart';

class Billings {
  int? idBilling;
  int? isIdInstallment;
  String? nameBilling;
  int? totalBilling;
  String? academicYear;
  String? billingDate;
  String? dueDate;
  String? additionalFile;
  List<Installments>? installments;

  Billings({
    this.idBilling,
    this.isIdInstallment,
    this.nameBilling,
    this.totalBilling,
    this.academicYear,
    this.billingDate,
    this.dueDate,
    this.additionalFile,
    this.installments,
  });

  Billings.fromJson(Map<String, dynamic> json) {
    idBilling = json['id_billing'];
    isIdInstallment = json['is_id_installment'];
    nameBilling = json['name_billing'];
    totalBilling = json['total_billing'];
    academicYear = json['academic_year'];
    billingDate = json['billing_date'];
    dueDate = json['due_date'];
    additionalFile = json['additional_file'];
    if (json['installments'] != null) {
      installments = <Installments>[];
      json['installments'].forEach((v) {
        installments!.add(Installments.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id_billing'] = idBilling;
    data['is_id_installment'] = isIdInstallment;
    data['name_billing'] = nameBilling;
    data['total_billing'] = totalBilling;
    data['academic_year'] = academicYear;
    data['billing_date'] = billingDate;
    data['due_date'] = dueDate;
    data['additional_file'] = additionalFile;
    if (installments != null) {
      data['installments'] = installments!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
