import 'package:flutter/material.dart';
import 'package:pokedex/app_color.dart';
import 'package:pokedex/detail_screen.dart';
import 'package:pokedex/pokedex_model.dart';
import 'package:pokedex/pokemon_widget.dart';

final bulbaUrl = 'https://static.wikia.nocookie.net/pokemon-revolution-online/images/2/21/001Bulbasaur.png/revision/latest?cb=20160117061823';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final  listPokemon =  [
    PokedexModel(
      color: Colors.green,
      name: 'Bulbasaur',
      number: '#001',
      imageUrl: bulbaUrl,
      description: 'There is a plant seed on its back right from the day this Pokémon is born. The seed slowly grows larger',
      weight: '6,9 kg',
      height: '0,7 m',
      moves: 'Chlorophyll \n Overgrow',
      type: 'Grass', hp: '045', atk: '049', def: '049', satk: '065', sdef: '065', spd: '045',
    ),
    PokedexModel(
      color: AppColors.charmander_scin,
      name: 'Charmander',
      number: '#004',
      imageUrl: 'https://static.wikia.nocookie.net/pokemon-revolution-online/images/7/73/004Charmander.png/revision/latest?cb=20160124202623',
      description: 'It has a preference for hot things. When it rains, steam is said to spout from the tip of its tail.',
      weight: '8,5 kg',
      height: '0,6 m',
      moves: 'Mega-Punch\n Fire-Punch',
      type: 'Fire', hp: '039', atk: '052', def: '043', satk: '060', sdef: '050', spd: '065',
    ),
    PokedexModel(
      color: Colors.blue,
      name: 'Squirtle',
      number: '#007',
      imageUrl: 'https://static.wikia.nocookie.net/pokemon-revolution-online/images/3/39/007Squirtle.png/revision/latest?cb=20160124202625',
      description: 'When it retracts its long neck into its shell, it squirts out water with vigorous force.',
      weight: '9.0 kg',
      height: '0.5 m',
      moves: 'Torrent \n Rain-Dish',
      type: 'Water', hp: '044', atk: '048', def: '065', satk: '050', sdef: '064', spd: '043',
    ),
    PokedexModel(
      color: AppColors.butterfree_scin,
      name: 'Butterfree',
      number: '#012',
      imageUrl: 'https://static.wikia.nocookie.net/pokemon-revolution-online/images/d/d1/012Butterfree.png/revision/latest?cb=20160127233648',
      description: 'In battle, it flaps its wings at great speed to release highly toxic dust into the air. ',
      weight: '32,0 kg',
      height: '1,1 m',
      moves: 'Compound-Eyes \n Tinted-Lens',
      type: 'Bug', hp: '060', atk: '045', def: '050', satk: '090', sdef: '080', spd: '070',
    ),
    PokedexModel(
      color: Colors.yellow,
      name: 'Pikachu',
      number: '#025',
      imageUrl: 'https://static.wikia.nocookie.net/pokemon-revolution-online/images/0/0d/025Pikachu.png/revision/latest?cb=20160124202626',
      description: 'Pikachu that can generate powerful electricity have cheek sacs that are extra soft and super stretchy.',
      weight: '6,0 kg',
      height: '0,4 m',
      moves: 'Mega-Punch \n Pay-Day',
      type: 'Electric', hp: '035', atk: '055', def: '040', satk: '050', sdef: '050', spd: '090',
    ),
    PokedexModel(
      color: Colors.purple,
      name: 'Gastly',
      number: '#092',
      imageUrl: 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/092.png',
      description: 'Born from gases, anyone would faint if engulfed by its gaseous body, which contains poison.',
      weight: '0,1 kg',
      height: '1,3 m',
      moves: 'Levitate',
      type: 'Ghost', hp: '030', atk: '035', def: '030', satk: '100', sdef: '035', spd: '080',
    ),
    PokedexModel(
      color: AppColors.ditto_scin,
      name: 'Ditto',
      number: '#132',
      imageUrl: 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/132.png',
      description: 'It can reconstitute its entire cellular structure to change into what it sees, but it returns to normal when it relaxes.',
      weight: '4,0 kg',
      height: '0,3 m',
      moves: 'Limber \n Imposter',
      type: 'Normal', hp: '048' , atk: '048', def: '048', satk: '048', sdef: '048', spd: '048',
    ),
    PokedexModel(
      color: Colors.pinkAccent,
      name: 'Mew',
      number: '#152',
      imageUrl: 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/151.png',
      description: 'When viewed through a microscope, this Pokémon’s short, fine, delicate hair can be seen.',
      weight: '4,0 kg',
      height: '0,4 m',
      moves: 'Synchronize',
      type: 'Psychic', hp: '100', atk: '100', def: '100', satk: '100', sdef: '100', spd: '100',
    ),
    PokedexModel(
      color: AppColors.aron_scin,
      name: 'Aron',
      number: '#304',
      imageUrl: 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/304.png',
      description: 'It eats iron ore - and sometimes railroad tracks - to build up the steel armor that protects its body.',
      weight: '60,0 kg',
      height: '0,4 m',
      moves: 'Sturdy \n Rock-Head',
      type: 'Steel', hp: '050', atk: '070', def: '100', satk: '040', sdef: '040', spd: '030',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24.0,horizontal: 16),
              child: Row(
                children: [Icon(Icons.catching_pokemon,size: 32,),
                Text(
                  'Pokedex',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold
                  ),
                ),
                  Spacer(),
                  Icon(Icons.arrow_downward),
                ],
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: listPokemon.length,
                itemBuilder: (context, index) {
                  final pokemon = listPokemon[index];
                  return InkWell(
                    onTap: (){
                      Navigator.push(
                          context, MaterialPageRoute(
                          builder: (context)=> DetailScreen(
                              model: pokemon,
                          ),
                        ),
                      );
                    },
                    child: PokemonWidget(
                      color: pokemon.color,
                      name: pokemon.name,
                      number: pokemon.number,
                      imageUrl: pokemon.imageUrl,
                    ),
                  );
                },
              ),
            )

          ],
        ),
      ),
    );
  }
}
