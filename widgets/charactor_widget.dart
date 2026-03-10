import 'package:flutter/material.dart';
import '../models/players.dart';

class CharacterWidget extends StatelessWidget {

  final Player player;

  const CharacterWidget({super.key, required this.player});

  @override
  Widget build(BuildContext context) {

    return Stack(
      alignment: Alignment.center,
      children: [

        /// 기본 캐릭터
        Image.asset(
          "assets/character/base.png",
          width: 150,
        ),

        /// 근육
        if(player.items.contains("muscle"))
          Image.asset(
            "assets/items/muscle.png",
            width: 150,
          ),

        /// 안경
        if(player.items.contains("glasses"))
          Image.asset(
            "assets/items/glasses.png",
            width: 150,
          ),

        /// 노트북
        if(player.items.contains("laptop"))
          Image.asset(
            "assets/items/laptop.png",
            width: 150,
          ),
      ],
    );
  }
}