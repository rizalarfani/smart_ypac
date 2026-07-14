class PaymentChannelModel {
  int? id;
  String? namaKategori;
  String? namaChannel;
  String? codeChannel;
  String? nominalChannel;
  int? persentaseChannel;
  String? keteranganChannel;
  String? logoChannel;

  PaymentChannelModel({
    this.id,
    this.namaKategori,
    this.namaChannel,
    this.codeChannel,
    this.nominalChannel,
    this.persentaseChannel,
    this.keteranganChannel,
    this.logoChannel,
  });

  PaymentChannelModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    namaKategori = json['nama_kategori'];
    namaChannel = json['nama_channel'];
    codeChannel = json['code_channel'];
    nominalChannel = json['nominal_channel'];
    persentaseChannel = json['persentase_channel'];
    keteranganChannel = json['keterangan_channel'];
    logoChannel = json['logo_channel'];
  }
}
