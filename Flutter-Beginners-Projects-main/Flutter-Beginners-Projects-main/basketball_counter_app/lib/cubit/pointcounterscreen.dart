import 'package:basketball_counter_app/cubit/counter_cubit.dart';
import 'package:basketball_counter_app/cubit/counterstate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PointsCounter extends StatelessWidget {
  void addOnePoint() {
    print('add one point');
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(),
      child: BlocBuilder<CounterCubit, CounterState>(
        builder: (context, state) {
          final cubit = CounterCubit.get(context);
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.orange,
              title: Text('Points Counter'),
            ),
            body: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        height: 500,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              'Team E',
                              style: TextStyle(
                                fontSize: 32,
                              ),
                            ),
                            Text(
                              '${cubit.teamAcounter}',
                              style: TextStyle(
                                fontSize: 150,
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.all(8),
                                backgroundColor: Colors.orange,
                                minimumSize: Size(150, 50),
                              ),
                              onPressed: () {
                                cubit.teamAPlusOnePoint(buttonNumber: 1);
                                // setState(() {
                                //   teamAPoints++;
                                // });
                                //print(teamAPoints);
                              },
                              child: Text(
                                'Add 1 Point ',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                minimumSize: Size(150, 50),
                              ),
                              onPressed: () {
                                cubit.teamAPlusOnePoint(buttonNumber: 2);
                                // setState(() {
                                //   teamAPoints += 2;
                                // });
                              },
                              child: Text(
                                'Add 2 Point',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                minimumSize: Size(150, 50),
                              ),
                              onPressed: () {
                                cubit.teamAPlusOnePoint(buttonNumber: 3);
                                // setState(() {
                                //   teamAPoints += 3;
                                // });
                              },
                              child: Text(
                                'Add 3 Point ',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 500,
                        child: VerticalDivider(
                          indent: 50,
                          endIndent: 50,
                          color: Colors.grey,
                          thickness: 1,
                        ),
                      ),
                      Container(
                        height: 500,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              'Team B',
                              style: TextStyle(
                                fontSize: 32,
                              ),
                            ),
                            Text(
                              '${cubit.teamBcounter}',
                              style: TextStyle(
                                fontSize: 150,
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.all(8),
                                backgroundColor: Colors.orange,
                                minimumSize: Size(150, 50),
                              ),
                              onPressed: () {
                                cubit.teamBPlusOnePoint(buttonNumber: 1);
                                // setState(() {
                                //   teamBPoints++;
                                // });
                              },
                              child: Text(
                                'Add 1 Point ',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                minimumSize: Size(150, 50),
                              ),
                              onPressed: () {
                                cubit.teamBPlusOnePoint(buttonNumber: 2);
                                // setState(() {
                                //   teamBPoints += 2;
                                // });
                              },
                              child: Text(
                                'Add 2 Point ',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                minimumSize: Size(150, 50),
                              ),
                              onPressed: () {
                                cubit.teamBPlusOnePoint(buttonNumber: 3);
                                // setState(() {
                                //   teamBPoints += 3;
                                // });
                              },
                              child: Text(
                                'Add 3 Point ',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.all(8),
                      backgroundColor: Colors.orange,
                      minimumSize: Size(150, 50),
                    ),
                    onPressed: () {
                      cubit.resetpoint();
                      // setSrtate(() {
                      //   teamAPoints = 0;
                      //   teamBPoints = 0;
                      // });
                    },
                    child: Text(
                      'Reset',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
