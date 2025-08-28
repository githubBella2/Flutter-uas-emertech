import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:uas_emertech_160419104_1604107/screens/detailmeme.dart';

import '../class/meme.dart';

// class Home extends StatelessWidget{
//   @override
//   Widget build(BuildContext context){
//     return Scaffold(
//       // appBar: AppBar(
//       //   // title: const Text('Home'),
//       // ),
//       body:  Center(
//         child: Container(
//           decoration: const BoxDecoration(
//               image: DecorationImage(
//                   image: NetworkImage("https://c.tenor.com/yfnkt0pk3CgAAAAM/rust-dance.gif"),
//                   fit: BoxFit.cover
//               )
//           ),
//           constraints: const BoxConstraints.expand(),
//           child: const Center(child: Text('This is Home', style: TextStyle(color: Colors.green),),),
//         ),
//       ),
//     );
//   }
// }

class Home extends StatefulWidget {
  // final int memeID;

  const Home({super.key});
  //  const Home({
  //   Key? key,
  //   required this.memeID,
  // }) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Meme> PopMemes = [];

  Future<String> fetchData() async {
    final response = await http.get(
        Uri.parse("https://ubaya.fun/flutter/160419107/uas/uas_getmeme.php"));
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to read API');
    }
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
                        // ListTile(

                        // title: Text(PopMovs[index].title),
                        // subtitle: Text(PopMovs[index].overview),

                        // leading: Icon(Icons.movie, size: 30),
                        // title: GestureDetector(
                        //     child: Text(PopMemes[index].text_atas),
                        //     onTap: () {
                        //       // Navigator.push(
                        //       //   ctx,
                        //       //   MaterialPageRoute(
                        //       //     builder: (context) =>
                        //       //         DetailPop(movieID: PMs[index].id),
                        //       //   ),
                        //       // );
                        //     }),
                        // )

                        Column(children: [
                          // Container(
                          //   width: 250,
                          //   height: 250,
                          //   child: Image.network(
                          //     PopMemes[index].url_gambar,
                          //     fit: BoxFit.contain,
                          //   ),
                          // ),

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
                                child: ElevatedButton.icon(
                                    onPressed: () {
                                      addLike(PopMemes[index].idmemes);
                                      // setState(() {
                                      //   icon:
                                      //   Icon(Icons.favorite, color: Colors.deepOrange);
                                      // });
                                    },
                                    icon: Icon(Icons.favorite,
                                        color: Colors.white),
                                    label: Text(""))),
                            Container(
                                padding: EdgeInsets.all(10.0),
                                child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(PopMemes[index].jumlah_like +" likes",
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

  void addLike(int id) async {
    // itemBuilder:
    // (BuildContext ctx, int index) async {
    print(id);
    final response = await http.post(
        Uri.parse("https://ubaya.fun/flutter/160419107/uas/uas_addLike.php"),
        body: {'idmeme': id.toString()});
    if (response.statusCode == 200) {
      Map json = jsonDecode(response.body);
      if (json['result'] == 'success') {
        bacaData();
        if (!mounted) return;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Sukses menyukai')));
      }
    } else {
      throw Exception('Failed to read API');
    }
    // };
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: DaftarMeme(PopMemes),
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

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    bacaData();
  }
}
