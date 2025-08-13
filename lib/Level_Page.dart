import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:logo_quiz/DataModel.dart';
import 'AllData.dart';
import 'Quiz_Ans.dart';
import 'main.dart';

class LevelPage extends StatefulWidget {
  int catIndex;
  LevelPage(this.catIndex, {super.key});

  @override
  State<LevelPage> createState() => _LevelPageState();
}

class _LevelPageState extends State<LevelPage> {
  List<String> tapList = [];

  @override
  void initState()
  {
    super.initState();
    _initImages();
    _initImages2();
    tapList = List.filled(AllData.image.length, 'untap');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff173358),
        title: Center(
          child: Text(
            '${AllData.level[widget.catIndex]}',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
        ),
        itemCount: AllData.image.length,
        itemBuilder: (context, index) {
          bool isWin = Preference.getLogoWinState(widget.catIndex, index);
          return InkWell(
            onTap: () {
              var imageNameWithExtension = AllData.image[index].split('/').last;
              var imageName = imageNameWithExtension.split('.').first;
              var parts = imageName.split('_');
              String nameOfImage = '';

              if(parts.length>2)
              {
                nameOfImage = parts.sublist(2, parts.length - 1).join('_');
              }
              else
              {
                nameOfImage = imageName;
              }
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return QuizAns(index, widget.catIndex, nameOfImage);
              })).then((value) {
                if(value==true) {
                     Preference.setLogoWinState(widget.catIndex, index);
                     setState(() {});
                }
              });
            },
            child: Container(
              margin: EdgeInsets.all(10),
              child: Stack(
                children: [
                  Image.asset(
                    (isWin)?AllData.completeimgs[index]:AllData.image[index],
                    fit: BoxFit.cover,
                  ),
                  if(isWin)
                    Container(
                      margin: EdgeInsets.all(5),
                      alignment: Alignment.bottomRight,
                      child: Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 30,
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

  Future _initImages() async {
    final manifestContent = await rootBundle.loadString('AssetManifest.json');
    final Map<String, dynamic> manifestMap = json.decode(manifestContent);

    final imagePaths = manifestMap.keys
        .where((String key) => key.contains('images/Incomplete/Level${widget.catIndex + 1}/'))
        .where((String key) => key.contains('.png'))
        .toList();

    print("Incomplete Imgs = $imagePaths");
    AllData.image = imagePaths;

    AllData.myData.clear();
    for (int i = 0; i < AllData.image.length; i++) {
      String imageName = AllData.image[i];
      imageName = imageName.split('/')[3];
      imageName = imageName.split('_')[2];

      var abcList = "abcdefghijklmnopqrstuvwxyz".split("");
      abcList.shuffle();

      List optionList = [];

      for (int i = 0; i < 14 - imageName.length; i++) {
        optionList.add(abcList[i]);
      }

      optionList.addAll(imageName.split(""));
      optionList.shuffle();
      int cnt = 0;
      List imgList = List.filled(imageName.length, "");
      List visibleList = List.filled(14, "");
      AllData.myData.add(DataModel(imgList, optionList, visibleList, cnt, imageName));
      print("Image Name = ${AllData.myData[i].imgName}");
    }
    setState(() {});
  }

  Future _initImages2() async
  {
    final manifestContent = await rootBundle.loadString('AssetManifest.json');
    final Map<String, dynamic> manifestMap = json.decode(manifestContent);

    final imagePaths = manifestMap.keys
        .where((String key) => key.contains('images/complete/Level${widget.catIndex + 1}/'))
        .where((String key) => key.contains('.png'))
        .toList();

    print("Complete Imgs = $imagePaths");
    AllData.completeimgs = imagePaths;

    setState(() {});
  }
}