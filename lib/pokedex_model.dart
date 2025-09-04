import 'package:flutter/material.dart';

class PokedexModel {
  final String name;
  final String number;
  final String imageUrl;
  final Color color;
  final String description;
  final String weight;
  final String height;
  final String moves;
  final String type;
  final String hp;
  final String atk;
  final String def;
  final String satk;
  final String sdef;
  final String spd;


  PokedexModel({
    required this.hp,
    required this.atk,
    required this.def,
    required this.satk,
    required this.sdef,
    required this.spd,
    required this.type,
    required this.weight,
    required this.height,
    required this.moves,
    required this.description,
    required this.name,
    required this.number,
    required this.imageUrl,
    required this.color,
  });
}
