class Meme {
  int idmemes;
  String url_gambar;
  String text_atas;
  String text_bawah;
  String jumlah_like;
  int idusers;
  List? komentar;

  Meme({
    required this.idmemes,
    required this.url_gambar,
    required this.text_atas,
    required this.text_bawah,
    required this.jumlah_like,
    required this.idusers,
    required this.komentar,

  });

  factory Meme.fromJson(Map<String, dynamic> json) {
    return Meme(
      idmemes: json['idmemes'] as int,
      url_gambar: json['url_gambar'] as String,
      text_atas: json['text_atas'] as String,
      text_bawah: json['text_bawah'] as String,
      jumlah_like: json['jumlah_like'] as String,
      idusers: json['idusers'],
      komentar: json['komentar']
    );
  }
}
