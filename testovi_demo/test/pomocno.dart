import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:testovi_demo/ekran.dart';

Future<void> ucitajRoboto() async {
  final bajtovi = File('fonts/Roboto-Regular.ttf').readAsBytesSync();
  await (FontLoader('Roboto')..addFont(Future.value(ByteData.sublistView(bajtovi)))).load();
}

Widget kartica({required double sirina, String? font, double uvecanje = 1.0}) => MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: font),
      home: MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(uvecanje)),
        child: Scaffold(body: Center(child: SizedBox(width: sirina, child: const KarticaRezervacije()))),
      ),
    );
