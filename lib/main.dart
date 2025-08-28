// ignore_for_file: prefer_const_constructors

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uas_emertech_160419104_1604107/class/profil.dart';
import 'package:uas_emertech_160419104_1604107/screens/creatememe.dart';
import 'package:uas_emertech_160419104_1604107/screens/home.dart';
import 'package:uas_emertech_160419104_1604107/screens/leaderboard.dart';
import 'package:uas_emertech_160419104_1604107/screens/login.dart';
import 'package:http/http.dart' as http;
import 'package:uas_emertech_160419104_1604107/screens/myCreation.dart';
import 'package:uas_emertech_160419104_1604107/screens/settings.dart';

int _currentIndex = 0;
final List<Widget> _screens = [
  Home(),
  MyCreation(),
  Leaderboard(),
  Settings(username: active_user)
];
final List<String> _title = ['Home', 'My creation', 'Leaderboard', 'Setting'];

Future<String> checkUser() async {
  final prefs = await SharedPreferences.getInstance();
  String user_id = prefs.getString("username") ?? '';
  return user_id;
}

void doLogout() async {
  final prefs = await SharedPreferences.getInstance();
  prefs.remove("username");
  main();
}

void main() {
  // runApp(const MyApp());
  WidgetsFlutterBinding.ensureInitialized();
  checkUser().then((String result) {
    if (result == '') {
      runApp(MyLogin());
    } else {
      active_user = result;
      runApp(MyApp());
    }
  });
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
      routes: {
        'setting': (context) => Settings(username: active_user),
        'mycreation': (context) => MyCreation(),
        'leaderboard': (context) => Leaderboard(),
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  Profil? pfl;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    bacaData();
  }

  Widget myDrawer() {
    if (pfl == null) {
      return const CircularProgressIndicator();
    }
    return Drawer(
      elevation: 16.0,
      child: Column(
        // ignore: prefer_const_literals_to_create_immutables
        children: <Widget>[
          UserAccountsDrawerHeader(
              accountName: Text(pfl!.nama_depan.toString() +
                  " " +
                  pfl!.nama_belakang.toString()),

              // Text(_nama_dep.toString() + " " + _nama_blk.toString()),
              accountEmail: Text(active_user),
              currentAccountPicture: CircleAvatar(
                  backgroundImage: NetworkImage(pfl!.link_ava.toString()))),
          ListTile(
            title: Text("Home"),
            leading: Icon(Icons.home),
          ),
          ListTile(
            title: Text("My Creation"),
            leading: Icon(Icons.emoji_emotions),
            onTap: () {
              Navigator.pushNamed(context, "mycreation");
            },
          ),
          ListTile(
            title: Text("Leaderboard"),
            leading: Icon(Icons.leaderboard),
            onTap: () {
              Navigator.pushNamed(context, "leaderboard");
            },
          ),
          ListTile(
            title: Text("Setting"),
            leading: Icon(Icons.settings),
            onTap: () {
              Navigator.pushNamed(context, "setting");
            },
          ),
          Divider(),
          ListTile(
            title: Text("Logout"),
            leading: Icon(Icons.logout),
            onTap: () {
              doLogout();
            },
          ),
        ],
      ),
    );
  }

  Widget myBottomBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      fixedColor: Colors.teal,
      unselectedItemColor: Colors.black,
      // ignore: prefer_const_literals_to_create_immutables
      items: [
        BottomNavigationBarItem(
          label: "Home",
          icon: Icon(Icons.home),
        ),
        BottomNavigationBarItem(
          label: "My creation",
          icon: Icon(Icons.emoji_emotions),
        ),
        // ignore: prefer_const_constructors
        BottomNavigationBarItem(
          label: "Leaderboard",
          icon: Icon(Icons.leaderboard),
        ),
        BottomNavigationBarItem(
          label: "Setting",
          icon: Icon(Icons.settings),
        ),
      ],
      onTap: (int index) {
        setState(() {
          _currentIndex = index;
        });
      },
    );
  }

  Future<String> fetchData() async {
    final response = await http.post(
        Uri.parse(
            "https://ubaya.fun/flutter/160419107/uas/uas_detailprofil.php"),
        body: {'username': active_user});
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to read API');
    }
  }

  bacaData() {
    fetchData().then((value) {
      Map json = jsonDecode(value);
      pfl = Profil.fromJson(json['data']);
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            // title: Text("ss"),
            Text(_title[_currentIndex]),
      ),
      body: _screens[_currentIndex],
      // _screens[_currentIndex],
      drawer: myDrawer(),
      bottomNavigationBar: myBottomBar(),
      floatingActionButton: myFAB(),

      //  Container(
      //   child: Align(alignment: Alignment.topRight,child: FloatingActionButton.extended(onPressed: null,label: Text("log"))),
      // ),
      // This trailing comma makes auto-formatting nicer for build methods.
    );
  }

  FloatingActionButton myFAB() {
    return FloatingActionButton(
      onPressed:()=>
      // (){}
       Navigator.push(
                    context,
                    new MaterialPageRoute(
                        builder: (context) => CreateMeme()))
      //  Navigator.push(context,
      //     MaterialPageRoute(builder: (context) => const CreateMeme({super.key}))),
      ,
      tooltip: 'Add new meme',
      child: const Icon(Icons.add),
    );
  }
}
