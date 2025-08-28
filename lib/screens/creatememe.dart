import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:image/image.dart' as img;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uas_emertech_160419104_1604107/screens/home.dart';

import '../class/meme.dart';

class CreateMeme extends StatefulWidget {
  // String username;
  const CreateMeme({super.key});
  // CreateMeme({super.key, required this.username});

  @override
  State<CreateMeme> createState() => _CreateMemeState();
}

class _CreateMemeState extends State<CreateMeme> {
  Future<int> checkUser() async {
    final prefs = await SharedPreferences.getInstance();
    int user_id = prefs.getInt("iduser") ?? 0;
    return user_id;
  }

  Future<String> fetchData() async {
    final response = await http.get(
        Uri.parse("https://ubaya.fun/flutter/160419107/uas/uas_getmeme.php"));
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to read API');
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkUser().then((int result) {
      iduser = result.toString();
      print("id: " + result.toString());
    });
  }

  String iduser = "";
  String _imgURL = "";
  String _bottomText = "";
  String _nama_belakang = "";
  String _topText = "";
  DateTime now = new DateTime.now();
  String _tgl_daftar = (new DateTime.now()).toString();

  String _link_ava = "";

  String _prev_gambar = "";
  List<Meme> PopMemes = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: 650,
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(30)),
            border: Border.all(width: 1),
            color: Colors.white,
            boxShadow: const [BoxShadow(blurRadius: 20)]),
        child: Column(
          children: [
            Text("Preview"),

            Stack(children: <Widget>[
              Container(
                width: 250,
                height: 250,
                margin: EdgeInsets.only(left: 555),
                child: Image.network(
                  _imgURL,
                  fit: BoxFit.contain,
                ),
              ),
              Container(
                  alignment: Alignment.topCenter,
                  child: Text(
                    _topText,
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 35.0),
                  )),
              Container(
                  margin: EdgeInsets.only(top: 185),
                  alignment: Alignment.bottomCenter,
                  child: Text(
                    _bottomText,
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 35.0),
                  )),
            ]),

            TextFormField(
              // padding: const EdgeInsets.all(10),
              // child: TextField(

              onChanged: (v) {
                _imgURL = v;
                // TampilFoto();
                setState(() {
                  _imgURL = v;
                });
              },
              decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Image URL',
                  hintText: 'Enter image url https://pict....'),
            ),
            // ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                onChanged: (v) {
                  _topText = v;
                  setState(() {
                    _topText = v;
                  });
                },
                decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Top Text',
                    hintText: 'Enter Top Text'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                onChanged: (v) {
                  setState(() {
                    _bottomText = v;
                  });
                },
                decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Bottom Text',
                    hintText: 'Enter Bottom Text'),
              ),
            ),

            Padding(
                padding: const EdgeInsets.all(5),
                child: Container(
                  height: 50,
                  width: 300,
                  decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(20)),
                  child: ElevatedButton(
                    onPressed: () {
                      //  .....
                      memeBaru();
                    },
                    child: const Text(
                      'Submit',
                      style: TextStyle(color: Colors.white, fontSize: 25),
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }

  bacaData() {
    PopMemes.clear();
    Future<String> data = fetchData();
    data.then((value) {
      Map json = jsonDecode(value);
      for (var mov in json["data"]) {
        // PopMovie pm = PopMovie.fromJson(mov);

        PopMemes.add(Meme.fromJson(mov));
      }
      setState(() {
        //dipakai utk mengubah variabel/value yg konek ke ui
        // _temp = value;
        // _temp = PMs[10].overview;
      });
    });
  }

  void memeBaru() async {
    // print("id: " + iduser);

    final response = await http.post(
        Uri.parse("https://ubaya.fun/flutter/160419107/uas/uas_addmeme.php"),
        body: {
          'url_gambar': _imgURL,
          'text_atas': _topText,
          'text_bawah': _bottomText,
          'jumlah_like': 0.toString(),
          'iduser': iduser
        });
    if (response.statusCode == 200) {
      Map json = jsonDecode(response.body);
      if (json['result'] == 'success') {
        bacaData();

        if (!mounted) return;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Sukses Menambah Meme Baru')));
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Home()
          ),
        );
        _imgURL = "";
        _topText = "";
        _bottomText = "";
      } else {
        throw Exception('Failed to read API');
      }
    }
  }
}
