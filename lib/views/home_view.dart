import 'package:basket_flutter/viewmodels/score_view_model.dart';
import 'package:flutter/material.dart';

import 'package:basket_flutter/l10n/app_localizations.dart';

class HomeView extends StatefulWidget{
  @override
  State<HomeView> createState() {
    return _HomeViewState();
  }
}

class _HomeViewState extends State<HomeView>{
  final ScoreViewModel viewModel = ScoreViewModel();

  void adicionarPontos(int time, int pontos){
    setState(() {
      viewModel.adicionarPontos(time, pontos);
    });
  }

  void voltarLance(){
    setState(() {
      viewModel.voltarLance();
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text(
                  '${viewModel.pontosTime1} x ${viewModel.pontosTime2}',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold
                  ),
            ),

            SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text(
                      loc.team1,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold
                      ),
                    ),

                    SizedBox(height: 30),

                    ElevatedButton(
                      onPressed: () {
                        adicionarPontos(1, 1);
                      },
                      child: Text(
                        loc.freeThrow
                      )
                    ),

                    ElevatedButton(
                      onPressed: () {
                        adicionarPontos(1, 2);
                      },
                      child: Text(
                        loc.twoPoints
                      )
                    ),

                    ElevatedButton(
                      onPressed: () {
                        adicionarPontos(1, 3);
                      },
                      child: Text(
                        loc.threePoints
                      )
                    ),
                  ],
                ),

                Column(
                  children: [
                    Text(
                      loc.team2,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold
                      ),
                    ),

                    SizedBox(height: 30),

                    ElevatedButton(
                      onPressed: () {
                        adicionarPontos(2, 1);
                      },
                      child: Text(
                        loc.freeThrow
                      )
                    ),

                    ElevatedButton(
                      onPressed: () {
                        adicionarPontos(2, 2);
                      },
                      child: Text(
                        loc.twoPoints
                      )
                    ),

                    ElevatedButton(
                      onPressed: () {
                        adicionarPontos(2, 3);
                      },
                      child: Text(
                        loc.threePoints
                      )
                    ),
                  ],
                )
              ]
            ),

            SizedBox(height: 40),

            ElevatedButton(
              onPressed: (){
                viewModel.podeVoltarLance() ? voltarLance() : null;
              },
              child: Text(
                loc.undoShot
              )
            )
          ],
        )
      ),
    );
  }
}