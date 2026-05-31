import 'package:flutter/material.dart';
import 'package:xo/xo/xo_game.dart';

class XoMainScreen extends StatelessWidget {
  static const String routeName = "XoMainScreen";

  const XoMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          image: DecorationImage(
        image: AssetImage('assets/images/bg.png'),
        fit: BoxFit.cover,
      )),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              const Image(
                fit: BoxFit.cover,
                width: double.infinity,
                image: AssetImage(
                  "assets/images/Groupxo.png",
                ),
              ),
              const Center(
                child: Text(
                  "Pick who goes first?",
                  style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w500,
                      color: Colors.white),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, XoGame.routeName);
                    },
                    child: Container(
                      margin: const EdgeInsets.all(10),
                      height: 160,
                      width: 160,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          image: const DecorationImage(
                              image: AssetImage("assets/images/x.png")),
                          borderRadius: BorderRadius.circular(29)),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, XoGame.routeName);
                    },
                    child: Container(
                      margin: const EdgeInsets.all(10),
                      height: 160,
                      width: 160,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          image: const DecorationImage(
                              image: AssetImage("assets/images/o.png")),
                          borderRadius: BorderRadius.circular(29)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
