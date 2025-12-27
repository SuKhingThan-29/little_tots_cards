import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/fruits.dart';

final fruitListProvider = Provider<List<Fruit>>((ref) => [
  Fruit(
    name: 'apple',
    imagePath: 'assets/images/apple.png',
    soundPath: 'sounds/apple.mp3',
  ),
  Fruit(
    name: 'ginger',
    imagePath: 'assets/images/ginger.png',
    soundPath: 'sounds/ginger.mp3',
  ),
  Fruit(
    name: 'strawberry',
    imagePath: 'assets/images/strawberry.png',
    soundPath: 'sounds/strawberry.mp3',
  ),
  Fruit(
    name: 'banana',
    imagePath: 'assets/images/banana.png',
    soundPath: 'sounds/banana.mp3',
  ),
  Fruit(
    name: 'orange',
    imagePath: 'assets/images/orange.png',
    soundPath: 'sounds/orange.mp3',
  ),
  Fruit(
    name: 'long beans',
    imagePath: 'assets/images/long beans.png',
    soundPath: 'sounds/long beans.mp3',
  ),
  Fruit(
    name: 'eggplant',
    imagePath: 'assets/images/eggplant.png',
    soundPath: 'sounds/eggplant.mp3',
  ),
  
  Fruit(
    name: 'mangosteen',
    imagePath: 'assets/images/mangosteen.png',
    soundPath: 'sounds/mangosteen.mp3',
  ),
  Fruit(
    name: 'jackfruit',
    imagePath: 'assets/images/jackfruit.png',
    soundPath: 'sounds/jackfruit.mp3',
  ),
  Fruit(
    name: 'plum',
    imagePath: 'assets/images/plum.png',
    soundPath: 'sounds/plum.mp3',
  ),
  Fruit(
    name: 'peach',
    imagePath: 'assets/images/peach.png',
    soundPath: 'sounds/peach.mp3',
  ),
  Fruit(
    name: 'avocado',
    imagePath: 'assets/images/avocado.png',
    soundPath: 'sounds/avocado.mp3',
  ),
  Fruit(
    name: 'watermelon',
    imagePath: 'assets/images/watermelon.png',
    soundPath: 'sounds/watermelon.mp3',
  ),
  Fruit(
    name: 'rambutan',
    imagePath: 'assets/images/rambutan.png',
    soundPath: 'sounds/rambutan.mp3',
  ),
  Fruit(
    name: 'snake gourd',
    imagePath: 'assets/images/snake gourd.png',
    soundPath: 'sounds/snake gourd.mp3',
  ),
  Fruit(
    name: 'mango',
    imagePath: 'assets/images/mango.png',
    soundPath: 'sounds/mango.mp3',
  ),
  Fruit(
    name: 'fruits',
    imagePath: 'assets/images/fruits.png',
    soundPath: 'sounds/fruits.mp3',
  ),
  Fruit(
    name: 'okra',
    imagePath: 'assets/images/okra.png',
    soundPath: 'sounds/okra.mp3',
  ),
  Fruit(
    name: 'asparagus',
    imagePath: 'assets/images/asparagus.png',
    soundPath: 'sounds/asparagus.mp3',
  ),
  Fruit(
    name: 'kiwi',
    imagePath: 'assets/images/kiwi.png',
    soundPath: 'sounds/kiwi.mp3',
  ),
  Fruit(
    name: 'potato',
    imagePath: 'assets/images/potato.png',
    soundPath: 'sounds/potato.mp3',
  ),
  Fruit(
    name: 'chayote',
    imagePath: 'assets/images/chayote.png',
    soundPath: 'sounds/chayote.mp3',
  ),
  Fruit(
    name: 'corn',
    imagePath: 'assets/images/corn.png',
    soundPath: 'sounds/corn.mp3',
  ),
  Fruit(
    name: 'kangkong',
    imagePath: 'assets/images/kangkong.png',
    soundPath: 'sounds/kangkong.mp3',
  ),
  Fruit(
    name: 'cherry',
    imagePath: 'assets/images/cherry.png',
    soundPath: 'sounds/cherry.mp3',
  ),
  Fruit(
    name: 'chilli',
    imagePath: 'assets/images/chilli.png',
    soundPath: 'sounds/chilli.mp3',
  ),
  Fruit(
    name: 'dragon fruit',
    imagePath: 'assets/images/dragon fruit.png',
    soundPath: 'sounds/dragon fruit.mp3',
  ),
  Fruit(
    name: 'broccoli',
    imagePath: 'assets/images/broccoli.png',
    soundPath: 'sounds/broccoli.mp3',
  ),
  Fruit(
    name: 'garlic',
    imagePath: 'assets/images/garlic.png',
    soundPath: 'sounds/garlic.mp3',
  ),
  
  Fruit(
    name: 'pineapple',
    imagePath: 'assets/images/pineapple.png',
    soundPath: 'sounds/pineapple.mp3',
  ),
  Fruit(
    name: 'cauliflower',
    imagePath: 'assets/images/cauliflower.png',
    soundPath: 'sounds/cauliflower.mp3',
  ),

  ////the next page

  Fruit(
    name: 'tomato',
    imagePath: 'assets/images/tomato.png',
    soundPath: 'sounds/tomato.mp3',
  ),
  Fruit(
    name: 'pomegranate',
    imagePath: 'assets/images/pomegranate.jpg',
    soundPath: 'sounds/pomegranate.mp3',
  ),
  Fruit(
    name: 'mushroom',
    imagePath: 'assets/images/mushroom.jpg',
    soundPath: 'sounds/mushroom.mp3',
  ),
  Fruit(
    name: 'tamarind',
    imagePath: 'assets/images/tamarind.png',
    soundPath: 'sounds/tamarind.mp3',
  ),
  Fruit(
    name: 'pumpkin',
    imagePath: 'assets/images/pumpkin.png',
    soundPath: 'sounds/pumpkin.mp3',
  ),
  Fruit(
    name: 'coconut',
    imagePath: 'assets/images/coconut.png',
    soundPath: 'sounds/coconut.mp3',
  ),
  Fruit(
    name: 'vegetables',
    imagePath: 'assets/images/vegetables.png',
    soundPath: 'sounds/vegetables.mp3',
  ),

  Fruit(
    name: 'pennywort',
    imagePath: 'assets/images/pennywort.png',
    soundPath: 'sounds/pennywort.mp3',
  ),
  Fruit(
    name: 'bean sprouts',
    imagePath: 'assets/images/bean sprouts.png',
    soundPath: 'sounds/bean sprouts.mp3',
  ),
  Fruit(
    name: 'leek',
    imagePath: 'assets/images/leek.png',
    soundPath: 'sounds/leek.mp3',
  ),
  Fruit(
    name: 'ride gourd',
    imagePath: 'assets/images/ride gourd.png',
    soundPath: 'sounds/ride gourd.mp3',
  ),
  Fruit(
    name: 'calabash',
    imagePath: 'assets/images/calabash.png',
    soundPath: 'sounds/calabash.mp3',
  ),
  Fruit(
    name: 'sweet potato',
    imagePath: 'assets/images/sweet potato.png',
    soundPath: 'sounds/sweet potato.mp3',
  ),
  Fruit(
    name: 'white radish',
    imagePath: 'assets/images/white radish.png',
    soundPath: 'sounds/white radish.mp3',
  ),
  Fruit(
    name: 'starfruit',
    imagePath: 'assets/images/starfruit.png',
    soundPath: 'sounds/starfruit.mp3',
  ),
  Fruit(
    name: 'carrot',
    imagePath: 'assets/images/carrot.png',
    soundPath: 'sounds/carrot.mp3',
  ),
  Fruit(
    name: 'cucumber',
    imagePath: 'assets/images/cucumber.png',
    soundPath: 'sounds/cucumber.mp3',
  ),
  Fruit(
    name: 'grapes',
    imagePath: 'assets/images/grapes.png',
    soundPath: 'sounds/grapes.mp3',
  ),
  Fruit(
    name: 'papaya',
    imagePath: 'assets/images/papaya.png',
    soundPath: 'sounds/papaya.mp3',
  ),
  Fruit(
    name: 'marrow',
    imagePath: 'assets/images/marrow.png',
    soundPath: 'sounds/marrow.mp3',
  ),
  Fruit(
    name: 'green peas',
    imagePath: 'assets/images/green peas.png',
    soundPath: 'sounds/green peas.mp3',
  ),
  Fruit(
    name: 'tapioca',
    imagePath: 'assets/images/tapioca.png',
    soundPath: 'sounds/tapioca.mp3',
  ),
  Fruit(
    name: 'lychee',
    imagePath: 'assets/images/lychee.png',
    soundPath: 'sounds/lychee.mp3',
  ),
  Fruit(
    name: 'pear',
    imagePath: 'assets/images/pear.png',
    soundPath: 'sounds/pear.mp3',
  ),
  Fruit(
    name: 'bitter gourd',
    imagePath: 'assets/images/bitter gourd.png',
    soundPath: 'sounds/bitter gourd.mp3',
  ),
  Fruit(
    name: 'lime',
    imagePath: 'assets/images/lime.png',
    soundPath: 'sounds/lime.mp3',
  ),
  Fruit(
    name: 'onion',
    imagePath: 'assets/images/onion.png',
    soundPath: 'sounds/onion.mp3',
  ),
  Fruit(
    name: 'guava',
    imagePath: 'assets/images/guava.png',
    soundPath: 'sounds/guava.mp3',
  ),
  Fruit(
    name: 'lemon',
    imagePath: 'assets/images/lemon.png',
    soundPath: 'sounds/lemon.mp3',
  ),
  //////
  Fruit(
    name: 'durian',
    imagePath: 'assets/images/durian.png',
    soundPath: 'sounds/durian.mp3',
  ),

]);

final fruitIndexProvider = StateProvider<int>((ref) => 0);
final buttonPlayProvider = StateProvider<bool>((ref) => true);
