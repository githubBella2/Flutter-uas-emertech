import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../class/meme.dart';
import 'detailmeme.dart';

// class MyCreation extends StatelessWidget{
//   @override
//   Widget build(BuildContext context){
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('My Creation'),
//       ),
//       body: const Center(
//         child: Text("This is My Creation "),
//       ),
//     );
//   }
// }

class MyCreation extends StatefulWidget {
  const MyCreation({super.key});

  @override
  State<MyCreation> createState() => _MyCreationState();
}

class _MyCreationState extends State<MyCreation> {
  List<Meme> PopMemes = [];

  Meme? _popmeme;
  String iduser = "";

  Future<int> checkUser() async {
    final prefs = await SharedPreferences.getInstance();
    int user_id = prefs.getInt("iduser") ?? 0;
    return user_id;
  }

  Future<String> fetchData() async {
    final response = await http.post(
        Uri.parse(
            "https://ubaya.fun/flutter/160419107/uas/uas_getmemeuser.php"),
        body: {'iduser': iduser.toString()});
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to read API');
    }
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

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkUser().then((int result) {
      iduser = result.toString();
      print("id user mycreation: " + iduser);
      bacaData();
    });
  }

  Widget DaftarMeme(meme) {
    if (meme != null) {
      return ListView.builder(
          itemBuilder: (BuildContext ctx, int index) {
            // ignore: unnecessary_new
            return new Card(
                elevation: 5,
                margin: EdgeInsets.all(10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        ctx,
                        MaterialPageRoute(
                          builder: (context) =>
                              DetailMeme(idmeme: PopMemes[index].idmemes),
                        ),
                      );
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                       

                        Column(children: [
                          Stack(children: <Widget>[
                            Container(
                              width: 250,
                              height: 250,
                              margin: EdgeInsets.only(left: 555),
                              child: Image.network(
                                PopMemes[index].url_gambar,
                                fit: BoxFit.contain,
                              ),
                            ),
                            Container(
                                alignment: Alignment.topCenter,
                                child: Text(
                                  PopMemes[index].text_atas,
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 35.0),
                                )),
                            Container(
                                margin: EdgeInsets.only(top: 185),
                                alignment: Alignment.bottomCenter,
                                child: Text(
                                  PopMemes[index].text_bawah,
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 35.0),
                                )),
                          ]),
                          Row(children: [
                            Container(
                                padding: EdgeInsets.all(10.0),
                                child: 
                                Icon(Icons.favorite, color: Colors.blue)
                                
                                
                                    
                                    
                                    ),
                            Container(
                                padding: EdgeInsets.all(10.0),
                                child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(PopMemes[index].jumlah_like + " likes",
                                        textAlign: TextAlign.left))),
                          ])
                        ])
                      ],
                    )));

            // return Text(P  opMovs[index].title.toString());
          },
          itemCount: PopMemes.length);
    } else {
      return Text("loading");
    }
  }

  @override
  Widget build(BuildContext context) {
     return Container(
      child: DaftarMeme(PopMemes),
    );
  }
}
