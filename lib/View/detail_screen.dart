import 'package:covid_tracker/View/world_states.dart';
import 'package:flutter/material.dart';

class DetailScreen extends StatefulWidget {
  String name,image;
  int totalCases, totalDeaths, totalRecovered, active, critical, todayDeaths, todayRecovered, test;
  DetailScreen({super.key,
    required this.name,
    required this.image,
    required this.totalCases,
    required this.totalDeaths,
    required this.totalRecovered,
    required this.active,
    required this.critical,
    required this.todayRecovered,
    required this.todayDeaths,
    required this.test,});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(widget.name, style: TextStyle(color: Colors.white),),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.deepPurpleAccent.shade400.withOpacity(0.7),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * .06),
                      child: Card(
                        child: Column(
                          children: [
                            SizedBox(height: MediaQuery.of(context).size.height * .06,),
                            ReusableRow(title: 'Total', value: widget.totalCases.toString()),
                            ReusableRow(title: 'Deaths', value: widget.totalDeaths.toString()),
                            ReusableRow(title: 'Recovered', value: widget.totalRecovered.toString()),
                            ReusableRow(title: 'Active', value: widget.active.toString()),
                            ReusableRow(title: 'Critical', value: widget.critical.toString()),
                            ReusableRow(title: 'Today Deaths', value: widget.todayDeaths.toString()),
                            ReusableRow(title: 'Today Recovered', value: widget.todayRecovered.toString()),
                            ReusableRow(title: 'Tests', value: widget.test.toString()),
                          ],
                        ),
                      ),
                    ),
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: NetworkImage(widget.image),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
