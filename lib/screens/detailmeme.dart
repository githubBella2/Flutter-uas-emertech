import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../class/meme.dart';
import 'package:http/http.dart' as http;

class DetailMeme extends StatefulWidget {
  int idmeme;
  DetailMeme({super.key, required this.idmeme});

  @override
  State<DetailMeme> createState() => _DetailMemeState();
}

class _DetailMemeState extends State<DetailMeme> {
  // List<Meme> PopMemes = [];
  Meme? _popmeme;
  String komenInput = "";
  String iduser = "";

  Future<int> checkUser() async {
    final prefs = await SharedPreferences.getInstance();
    int user_id = prefs.getInt("iduser") ?? 0;
    return user_id;
  }

  Future<String> fetchData() async {
    final response = await http.post(
        Uri.parse(
            "https://ubaya.fun/flutter/160419107/uas/uas_getdetailmeme.php"),
        body: {'id': widget.idmeme.toString()});
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to read API');
    }
  }

  bacaData() {
    fetchData().then((value) {
      Map json = jsonDecode(value);
      _popmeme = Meme.fromJson(json['data']);
      setState(() {});
    });
  }

  Widget tampilData() {
    if (_popmeme == null) {
      return const CircularProgressIndicator();
    }
    return Column(children: [
      Row(children: [
        Card(
            elevation: 10,
            margin: const EdgeInsets.only(left: 350),
            child: Column(children: [
              Stack(children: [
                Container(
                  width: 250,
                  height: 250,
                  margin: EdgeInsets.only(left: 100, right: 100),
                  child: Image.network(
                    _popmeme!.url_gambar,
                    fit: BoxFit.contain,
                  ),
                ),
                Container(
                    margin: EdgeInsets.only(left: 100),
                    alignment: Alignment.topCenter,
                    child: Text(
                      _popmeme!.text_atas,
                      style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 35.0),
                    )),
                Container(
                    margin: EdgeInsets.only(top: 185, left: 100),
                    alignment: Alignment.bottomCenter,
                    child: Text(
                      _popmeme!.text_bawah,
                      style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 35.0),
                    )),
              ]),
              Row(children: [
                Container(
                    padding: EdgeInsets.all(10.0),
                    child: ElevatedButton.icon(
                        onPressed: () {
                          // addLike(PopMemes[index].idmemes);
                          // setState(() {
                          //   icon:
                          //   Icon(Icons.favorite, color: Colors.deepOrange);
                          // });
                        },
                        icon: Icon(Icons.favorite, color: Colors.white),
                        label: Text(""))),
                Container(
                    padding: EdgeInsets.all(10.0),
                    child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(_popmeme!.jumlah_like,
                            textAlign: TextAlign.left))),
              ]),
            ]))
      ]),
      // Row(children: [
      Padding(
        padding: const EdgeInsets.all(10),
        child: ListView.builder(
            shrinkWrap: true,
            itemCount: _popmeme?.komentar?.length,
            itemBuilder: (BuildContext ctxt, int index) {
              return Card(
                  child: Column(children: [
                Text(_popmeme?.komentar?[index]['nama_depan'] +
                    " " +
                    _popmeme?.komentar?[index]['nama_belakang']),
                Text(_popmeme?.komentar?[index]['tanggal_komen']),
                Text(_popmeme?.komentar?[index]['isi_komentar']),
              ]));
            }),
      )
    ]);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    bacaData();
    checkUser().then((int result) {
      iduser = result.toString();
      print("id: " + result.toString());
    });
  }

  @override
  Widget build(BuildContext context) {
    // return Container(
    //   child: Text("idmeme: "+widget.idmeme.toString()),
    // );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail meme'),
      ),
      body: Container(
        child: Column(children: [
          tampilData(),
          TextFormField(
              onChanged: (v) {
                komenInput = v;
              },
              decoration: InputDecoration(
                  hintText: "Tulis komentar",
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 5.0, horizontal: 8.0),
                  filled: true)),
          ElevatedButton(
              onPressed: () {
                kirimKomen();
              },
              child: Icon(Icons.send))
        ]),
      ),
    );
  }

  void kirimKomen() async {
    // print("id: " + iduser);

    final response = await http.post(
        Uri.parse("https://ubaya.fun/flutter/160419107/uas/uas_addkomen.php"),
        body: {
          'iduser': iduser,
          'idmeme': widget.idmeme.toString(),
          'isi_komentar': komenInput,
          'tanggal': (new DateTime.now()).toString(),
        });
    if (response.statusCode == 200) {
      Map json = jsonDecode(response.body);
      if (json['result'] == 'success') {
        bacaData();
        

        if (!mounted) return;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Sukses Menambah Komentar Baru')));
      } else {
        throw Exception('Failed to read API');
      }
    }
  }
}
