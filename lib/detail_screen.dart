import 'package:flutter/material.dart';
import 'package:pokedex/pokedex_model.dart';

class DetailScreen extends StatelessWidget {
  final PokedexModel model;
  const DetailScreen({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: model.color,
        body: SafeArea(
        child: Stack(
          children: [
            Row(
              spacing: 12,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: IconButton(
                    iconSize: 34,
                    color: Colors.white,
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back),
                  ),
                ),
                Text(
                  model.name,
                  style: TextStyle(
                      fontSize: 34,
                      color: Colors.white,
                      fontWeight: FontWeight.bold
                  ),
                ),

                Spacer(),

                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Text(
                      model.number,
                    style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              right: 1,
              top: 1,
              child: Icon(
                Icons.catching_pokemon,
                size: 308,
                color: Colors.white.withValues(alpha: 0.3),
              ),
            ),

            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                margin: EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8)
                ),
                width: MediaQuery.of(context).size.width,
                height: 560,
                 child:  Column(
                   children: [
                     Padding(
                       padding: EdgeInsets.only(top: 45),
                       child: Container(
                         padding: EdgeInsets.symmetric(vertical:0,horizontal: 5),
                           height: 20,
                           decoration: BoxDecoration(
                               color: model.color,
                               borderRadius: BorderRadius.circular(12)
                           ),
                           child: Text(
                             model.type,
                             style: TextStyle(
                                 fontSize: 16,
                                 color: Colors.white,
                                  fontWeight: FontWeight.bold
                             ),
                           ),
                         ),
                     ),
                     Padding(
                       padding: const EdgeInsets.only(top: 30),
                       child: Text(
                         'About',
                         style: TextStyle(
                             color: model.color,
                             fontSize: 24,
                             fontWeight: FontWeight.bold
                         ),
                       ),
                     ),
                     Padding(
                       padding: const EdgeInsets.only(top: 30),
                       child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              // Weight
                              Icon(Icons.monitor_weight_outlined),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    model.weight,
                                    style: TextStyle(fontSize: 16, color: Colors.black),
                                  ),
                                  Text(
                                    "Weight",
                                    style: TextStyle(fontSize: 12, color: Colors.grey),
                                  ),
                                ],
                              ),

                              SizedBox(
                                height: 50,
                                child: VerticalDivider(
                                  color: Colors.grey,
                                  thickness: 1,
                                ),
                              ),

                              // Height
                              Icon(Icons.height),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    model.height,
                                    style: TextStyle(fontSize: 16, color: Colors.black),
                                  ),
                                  Text(
                                    "Height",
                                    style: TextStyle(fontSize: 12, color: Colors.grey),
                                  ),
                                ],
                              ),

                              SizedBox(
                                height: 50,
                                child: VerticalDivider(
                                  color: Colors.grey,
                                  thickness: 1,
                                ),
                              ),

                              // Moves
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    model.moves,
                                    style: TextStyle(fontSize: 16, color: Colors.black),
                                  ),
                                  Text(
                                    "Moves",
                                    style: TextStyle(fontSize: 12, color: Colors.grey),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                     ),
                     Padding(
                       padding: const EdgeInsets.only(left: 20,right: 20,top: 30),
                       child: Text(
                         model.description,
                         style: TextStyle(
                             color: Colors.black,
                             fontSize: 10
                         ),
                       ),
                     ),
                     Padding(
                       padding: const EdgeInsets.only(top: 30,bottom: 30),
                       child: Text(
                         'Base Stats',
                         style: TextStyle(
                             color: model.color,
                             fontSize: 24,
                             fontWeight: FontWeight.bold
                         ),
                       ),
                     ),
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          'HP','ATK','DEF','SATK','SDEF','SPD'
                        ].map((stat) =>
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: SizedBox(
                                width: 40,
                                child: Text(
                                  stat,
                                  textAlign: TextAlign.right,
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: model.color,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            )
                        ).toList(),
                      ),


                      SizedBox(
                        height: 130,
                        child: VerticalDivider(
                          color: Colors.grey,
                          thickness: 1,
                        ),
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          buildStatLine(model.hp, model.color),
                          buildStatLine(model.atk, model.color),
                          buildStatLine(model.def, model.color),
                          buildStatLine(model.satk, model.color),
                          buildStatLine(model.sdef, model.color),
                          buildStatLine(model.spd, model.color),
                        ],
                      ),
                    ],
                  ),
                ),
                   ],
                 )
                ),
              ),

              Positioned(
                  right: 1,
                  left: 1,
                  top: 1,
                  child: Container(
                    margin: EdgeInsets.only(top: 100),
                      child: Image.network(model.imageUrl,width: 200,height: 200,),
                  ),
              ),
            Positioned(
              right: 1,
              child: Container(
                margin: EdgeInsets.only(top: 193),
                child: Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white,
                    weight: 34
                ),
              ),
            ),
                Positioned(
                  left: 1,
                  child: Container(
                    margin: EdgeInsets.only(top: 193),
                    child: Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                      weight: 34,
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }
  Widget buildStatLine(String value, Color color) {
    double val = double.tryParse(value) ?? 0;
    double maxVal = 100;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 20,
            child: Text(
              value,
              style: TextStyle(fontSize: 10),
            ),
          ),
          SizedBox(width: 6),
          Stack(
            children: [
              Container(
                width: 250,
                height: 6,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              Container(
                width: val / maxVal * 100,
                height: 6,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
