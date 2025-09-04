import 'package:flutter/material.dart';

class PokemonWidget extends StatelessWidget {
  final Color color;
  final String name;
  final String number;
  final String imageUrl;
  const PokemonWidget(
      {super.key,
        required this.color,
        required this.name,
        required this.number,
        required this.imageUrl}
      );


  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
              color: color,
              width: 2)
      ),
      height: 115 ,
      width: 104 ,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end ,
        children: [
          SizedBox(height: 4,),
          Expanded(
              child: Text(number,
                style: TextStyle(
                    fontSize: 8 ,
                    color: color),
              ),
            ),
          Expanded(
            flex: 3,
            child: Center(
              child: Image.network(imageUrl),
            ),
          ),
          Expanded(
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: 24,
              color: color,
              child: Center(
                child: Text(name,
                  style: TextStyle(
                      fontSize: 10 ,
                      color: Colors.white
                  ),
                ),
              ),

            ),
          )
        ],
      ),
    );
  }
}
