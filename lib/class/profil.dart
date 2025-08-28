class Profil {
  String username;
  String nama_depan;
  String nama_belakang;
  String password;
  String tgl_daftar;
  String link_ava;
  int pengaturan_priv;

  Profil({
    required this.username,
    required this.nama_depan,
    required this.nama_belakang,
    required this.password,
    required this.tgl_daftar,
    required this.link_ava,
    required this.pengaturan_priv,
  });

  factory Profil.fromJson(Map<String, dynamic> json) {
    return Profil(
      username: json['username'] as String,
      nama_depan: json['nama_depan'] as String,
      nama_belakang: json['nama_belakang'] as String,
      password: json['password'] as String,
      tgl_daftar: json['tgl_daftar'] as String,
      link_ava: json['link_avatar'] as String,
      pengaturan_priv: json['pengaturan_privasi'] as int,
    );
  }
}
