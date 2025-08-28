import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uas_emertech_160419104_1604107/class/profil.dart';
import 'package:http/http.dart' as http;

import '../main.dart';

// class Settings extends StatelessWidget{
//   @override
//   Widget build(BuildContext context){
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Settings'),
//       ),
//       body: const Center(
//         child: Text("This is Settings "),
//       ),
//     );
//   }
// }

class Settings extends StatefulWidget {
  String username;

  Settings({super.key, required this.username});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  Profil? _pfl;
  String _nama_dep = "";
  String _nama_belakang = "";
  int _privasi = 0;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    bacaData();
  }

  Future<String> fetchData() async {
    final response = await http.post(
        Uri.parse(
            "https://ubaya.fun/flutter/160419107/uas/uas_detailprofil.php"),
        body: {'username': widget.username.toString()});
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to read API');
    }
  }

  bacaData() {
    fetchData().then((value) {
      Map json = jsonDecode(value);
      _pfl = Profil.fromJson(json['data']);
      setState(() {});
    });
  }

  // checkbox() {
  //   if (_pfl?.pengaturan_priv == 1) {
  //     _privasi = true;
  //   } else {
  //     _privasi = false;
  //   }
  // }

  Widget tampilData() {
    if (_pfl == null) {
      return const CircularProgressIndicator();
    }
    return Card(
        elevation: 10,
        margin: const EdgeInsets.all(10),
        child: Column(children: <Widget>[
          // Text(_pm!.title, style: const TextStyle(fontSize: 25)),
          Padding(
              padding: const EdgeInsets.all(10),
              child: CircleAvatar(
                backgroundImage: NetworkImage(_pfl!.link_ava.toString()),
              )),
          Padding(
              padding: EdgeInsets.all(5),
              child: Text(_pfl!.nama_depan + " " + _pfl!.nama_belakang)),
          Padding(
              padding: EdgeInsets.all(5),
              child: Text("Active since " + _pfl!.tgl_daftar)),
          Padding(padding: EdgeInsets.all(5), child: Text(_pfl!.username)),
          Padding(
              padding: EdgeInsets.all(10),
              child: TextFormField(
                decoration: InputDecoration(
                    labelText: 'First Name', hintText: _pfl!.nama_depan),
                onChanged: (value) {
                  _nama_dep = value;
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return _pfl!.nama_depan;
                  }
                  return null;
                },
              )),
          Padding(
              padding: EdgeInsets.all(10),
              child: TextFormField(
                decoration: InputDecoration(
                    labelText: 'Last Name', hintText: _pfl!.nama_belakang),
                onChanged: (value) {
                  _nama_belakang = value;
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return _pfl!.nama_belakang;
                  }
                  return null;
                },
              )),
          // Padding(
          //   padding: EdgeInsets.all(10),
          //   child: Checkbox(
          //     value: _privasi == 1 ? false : true,
          //     onChanged: (value) {
          //       setState(() {
          //         _privasi = value;
          //       });
          //     },
          //   ),
          // ),
          // Padding(padding: EdgeInsets.all(10), child: Text("Genre:")),
          // Padding(
          //     padding: const EdgeInsets.all(10),
          //     child: ListView.builder(
          //         shrinkWrap: true,
          //         itemCount: _pm?.genres?.length,
          //         itemBuilder: (BuildContext ctxt, int index) {
          //           return Text(_pm?.genres?[index]['genre_name']);
          //         })),
          // Padding(padding: EdgeInsets.all(10), child: Text(" Actress/Actor:")),
          // Padding(
          //     padding: const EdgeInsets.all(10),
          //     child: ListView.builder(
          //         shrinkWrap: true,
          //         itemCount: _pm?.casts?.length,
          //         itemBuilder: (BuildContext ctxt, int index) {
          //           return Text(_pm?.casts?[index]['person_name'] +
          //               " - " +
          //               _pm?.casts?[index]['character_name']);
          //         })),
          Padding(
              padding: EdgeInsets.all(10),
              child: ElevatedButton(
                  child: Text('Edit'),
                  onPressed: () async {
                    // print("hasil " + _privasi.toString());
                    final response = await http.post(
                        Uri.parse(
                            "https://ubaya.fun/flutter/160419107/uas/uas_editprofil.php"),
                        body: {
                          'username': _pfl!.username.toString(),
                          'nama_depan': _nama_dep.toString(),
                          'nama_belakang': _nama_belakang.toString(),
                        });
                    if (response.statusCode == 200) {
                      Map json = jsonDecode(response.body);
                      if (json['result'] == 'success') {
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Sukses mengedit Data')));
                      }
                    } else {
                      throw Exception('Failed to read API');
                    }
                  }
                  // onPressed: () {
                  //   // Navigator.push(
                  //   //   context,
                  //   //   MaterialPageRoute(
                  //   //       builder: (context) =>
                  //   //           EditPopMovie(movieID: widget.movieID)
                  //   //       // EditPopMovie(movieID: widget.movieID),
                  //   //       ),
                  //   // );
                  // },
                  )),
          // Padding(
          //     padding: EdgeInsets.all(10),
          //     child: ElevatedButton(
          //       child: Text('Delete'),
          //       onPressed: () async {
          //         final response = await http.post(
          //             Uri.parse(
          //                 "https://ubaya.fun/flutter/160419107/flutter/deletemovie.php"),
          //             body: {
          //               'id': widget.movieID.toString(),
          //             });
          //         if (response.statusCode == 200) {
          //           Map json = jsonDecode(response.body);
          //           if (json['result'] == 'success') {
          //             if (!mounted) return;
          //             ScaffoldMessenger.of(context).showSnackBar(
          //                 SnackBar(content: Text('Sukses Menghapus Data')));
          //           }
          //         } else {
          //           throw Exception('Failed to read API');
          //         }
          //         // ignore: use_build_context_synchronously
          //         Navigator.push(
          //           context,
          //           MaterialPageRoute(builder: (context) => PopularMovies()
          //               // EditPopMovie(movieID: widget.movieID),
          //               ),
          //         );

          //       },
          //     ))
        ]));
  }

   FloatingActionButton myFAB() {
    return FloatingActionButton(
      onPressed: ()=>doLogout() ,
      tooltip: 'Log out',
      child: const Icon(Icons.logout),
    );
  }

   doLogout() async {
  final prefs =  await SharedPreferences.getInstance();
  prefs.remove("username");
  main();
    // print('pressed');
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        // appBar: AppBar(
        //   // title: const Text('Detail of Popular Movie'),
        // ),
        body: ListView(children: [tampilData()],
            // <Widget>[Text(widget.movieID.toString()
            // )]
            ),
            floatingActionButton:Container(child: Align(alignment: Alignment.topRight,
            child: myFAB()))
           );
  }
}
