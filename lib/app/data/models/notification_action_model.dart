/// Respons sederhana `{status, message}` untuk endpoint device-token
/// (daftar/hapus) dan tandai-dibaca.
class NotificationActionModel {
  bool? status;
  String? message;

  NotificationActionModel({this.status, this.message});

  NotificationActionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'status': status, 'message': message};
  }
}
