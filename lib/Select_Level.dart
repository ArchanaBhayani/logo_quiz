import 'package:flutter/material.dart';
import 'package:logo_quiz/main.dart';
import 'AllData.dart';
import 'Level_Page.dart';

class Select_Level extends StatefulWidget {
   Select_Level({super.key});

    @override
    State<Select_Level> createState() => _Select_LevelState();
}

class _Select_LevelState extends State<Select_Level> {
  List<String> tapList=[];
  @override
  void initState()
  {
    super.initState();
    tapList = List.filled(AllData.level.length, 'untap');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff173358),
        title: Center(
          child: Text(
            'Choose Level',
            style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20
            ),
          ),
        ),
      ),
      body: ListView.builder(
          itemCount: AllData.level.length,
          itemBuilder: (context , index){

            int totalLogos = AllData.image.length;
            int wonLogos = Preference.getWonLogosCount(index);
            double progress = (totalLogos>0)?wonLogos/totalLogos:0.0;

            return InkWell(
              onTap: (){
                Preference.setLevelIndex(index);
                Preference.setLogoIndex(0);
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return LevelPage(index);
                }));
              },
              onTapDown: (details){
                setState(() {
                  tapList[index]='tap';
                });
              },
              onTapUp: (details){
                setState(() {
                  tapList[index]='untap';
                });
              },
              onTapCancel: (){
                setState(() {
                  tapList[index]='untap';
                });
              },
              child: Card(
                color: tapList[index]== 'tap' ? Colors.indigo: Colors.white,
                child: ListTile(
                  leading: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        colors: [Colors.red,Colors.yellow],
                        center: Alignment.center,
                        radius: 0.8,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        "${wonLogos}/${totalLogos}",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20
                        ),
                      ),
                    ),
                  ),
                  title: Text(
                    '${AllData.level[index]}',
                    style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                  subtitle: LinearProgressIndicator(
                    borderRadius: BorderRadius.circular(20),
                    minHeight: 10,
                    value: progress,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Colors.black,
                    ),
                  ),
                ),
              ),
            );
          }),
    );
  }
}
