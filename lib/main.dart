import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'AllData.dart';
import 'Select_Level.dart';

void main()
{
  WidgetsFlutterBinding.ensureInitialized();
  Preference.initPref();

  runApp(MaterialApp(
    home: HomePage(),
    debugShowCheckedModeBanner: false,
  ));
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();

}
class _HomePageState extends State<HomePage> {
  @override
  void initState()
  {
    // TODO: implement initState
    super.initState();
    int levelIndex = Preference.getLevelIndex();
    int logoIndex = Preference.getLogoIndex();
    print('Level Index: $levelIndex');
    print('Logo Index: $logoIndex');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Column(
            children:[
              Stack(
                children: [
                  Container(
                    margin: EdgeInsets.all(10),
                    child: Image.asset(
                      'images/main_background_top_logos.png',
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'LOGO GAME',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          'Quiz your brands knowledge',
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Spacer(),
              Stack(
                children: [
                  InkWell(
                    onTap: (){
                      Navigator.push(context,MaterialPageRoute(builder: (context){
                        return Select_Level();
                      }));
                    },
                    child: Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          colors: [Colors.indigo, Colors.black87],
                          center: Alignment.center,
                          radius: 0.8,
                        ),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black45,
                            blurRadius: 20,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          'PLAY',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: 50,
                    height: 50,
                    margin: EdgeInsets.only(left: 110, top: 10),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                            color: Colors.white,
                            blurRadius: 20,
                            offset: Offset(0, 4)
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        'LOGOS\n2/2626',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                      Icons.emoji_events, size: 40
                  ),
                  SizedBox(width: 30),
                  Icon(
                      Icons.bar_chart, size: 40
                  ),
                  SizedBox(width: 30),
                  Icon(
                      Icons.star, size: 40
                  ),
                ],
              ),
              Spacer(),
              Container(
                child: Image.asset(
                    'images/main_background_bottom_logos.png'
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
class Preference
{
  static SharedPreferences? prefs;

  static initPref() async
  {
    prefs = await SharedPreferences.getInstance();
  }

  static setLevelIndex(int index)
  {
    prefs?.setInt('Level_index', index);
  }

  static getLevelIndex()
  {
    return prefs?.getInt('Level_index') ?? 0;
  }

  static setLogoIndex(int index)
  {
    prefs?.setInt('Logo_index', index);
  }

  static getLogoIndex()
  {
    return prefs?.getInt('Logo_index') ?? 0;
  }

  static setLogoWinState(int levelno, int logono)
  {
    prefs?.setBool('Logo_win_${levelno}_${logono}', true);
    cntLogo(levelno);
  }

  static getLogoWinState(int levelno, int logono)
  {
    return prefs?.getBool('Logo_win_${levelno}_${logono}') ?? false;
  }

  static setWonLogoCount(int levelno, int count)
  {
    prefs?.setInt('won_logos_$levelno', count);
  }

  static getWonLogosCount(int levelno)
  {
    return prefs?.getInt('won_logos_$levelno') ?? 0;
  }

  static cntLogo(int levelno)
  {
      int count=0;
      for(int i=0; i<AllData.image.length; i++)
      {
          if(getLogoWinState(levelno, i))
          {
            count++;
          }
      }
      setWonLogoCount(levelno, count);
  }
}
