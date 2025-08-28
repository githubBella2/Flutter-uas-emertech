// ignore_for_file: prefer_final_fields

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:http/http.dart' as http;

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  String _username = "";
  String _nama_depan = "";
  String _nama_belakang = "";
  String _password = "";
  DateTime now = new DateTime.now();
  String _tgl_daftar = (new DateTime.now()).toString();
  // (new DateTime(now.year, now.month, now.day)).toString();
  String _link_ava = "";
  // String _link_ava = "";

  void register() async {
    final response = await http.post(
        Uri.parse("https://ubaya.fun/flutter/160419107/uas/uas_adduser.php"),
        body: {
          'username': _username,
          'nama_depan': _nama_depan,
          'nama_belakang': _nama_belakang,
          'password': _password,
          'tgl_daftar': _tgl_daftar,
          'link_ava': _link_ava,
        });
    if (response.statusCode == 200) {
      Map json = jsonDecode(response.body);
      if (json['result'] == 'success') {
        if (!mounted) return;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Sukses Menambah User')));
      }
    } else {
      throw Exception('Failed to read API');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register'),
      ),
      body: 
      Container(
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
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                onChanged: (v) {
                  _username = v;
                },
                decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Username',
                    hintText: 'Enter valid username id as abc@gmail.com'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                onChanged: (v) {
                  _password = v;
                },
                decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'password',
                    hintText: 'Enter valid password'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                onChanged: (v) {
                  _nama_depan = v;
                },
                decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Nama Depan',
                    hintText: 'Enter valid nama depan '),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                onChanged: (v) {
                  _nama_belakang = v;
                },
                decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Nama Belakang',
                    hintText: 'Enter valid nama belakang'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                onChanged: (v) {
                  _link_ava = v;
                },
                decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Link Avatar',
                    hintText: 'Enter valid URL avatar'),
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
                      register();
                      // print(_tgl_daftar);
                      // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Register()));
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
}
