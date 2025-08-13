import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:logo_quiz/DataModel.dart';
import 'package:logo_quiz/Level_Page.dart';
import 'AllData.dart';
import 'main.dart';

class QuizAns extends StatefulWidget {
  int imgIndex;
  String nameOfImg;
  int levelno;

  QuizAns(this.imgIndex,this.levelno, this.nameOfImg,{super.key});

  @override
  State<QuizAns> createState() => _QuizAnsState();
}

class _QuizAnsState extends State<QuizAns> with WidgetsBindingObserver{
  List imgList = [];
  List<String> optionList = [];
  List visibleList = [];
  int cnt = 0;
  late PageController pageController;
  FlutterTts mytts = FlutterTts();
  AudioPlayer player = AudioPlayer();
  bool isPlay = false;

  @override
  Future<void> didChangeAppLifecycleState(AppLifecycleState state)
  async {
    if(state == AppLifecycleState.hidden)
      {
        await player.stop();
      }
    if(state == AppLifecycleState.resumed)
      {
        await player.play();
      }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    imgList = List.filled(widget.nameOfImg.length, "");
    pageController = PageController(initialPage: widget.imgIndex);
    initMusic();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff173358),
        title: Center(
          child: Text(
            'Logo ${widget.imgIndex + 1} / ${AllData.image.length}',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
        actions: [
          isPlay ? InkWell(
            onTap: (){
              player.pause();
              setState(() {
                isPlay=false;
              });
            },
              child: Container(
                margin: EdgeInsets.all(10),
                child: Icon(
                  Icons.volume_down,
                  color: Colors.white,
                ),
              ),
            ):
              InkWell(
                onTap: (){
                  player.play();
                  setState(() {
                    isPlay=true;
                  });
                },
                child: Container(
                  margin: EdgeInsets.all(10),
                  child: Icon(
                    Icons.volume_off,
                    color: Colors.white,
                  ),
                ),
              )
        ],
      ),
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          player.stop();
          if(!didPop)
          {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
              return LevelPage(widget.levelno);
            }));
          }
        },
        child: PageView.builder(
          controller: pageController,
          itemCount: AllData.myData.length,
          onPageChanged: (value) {
            widget.imgIndex = value;
            setState(() {
            });
          },
          itemBuilder: (context, index) {
            bool isWin= Preference.getLogoWinState(widget.levelno, widget.imgIndex);
            DataModel data = AllData.myData[index];
            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        if(widget.imgIndex>0)
                        {
                          setState(() {
                            widget.imgIndex--;
                          });
                          pageController.jumpToPage(widget.imgIndex);
                        }
                      },
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.grey,
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 300,
                        child: Container(
                          margin: EdgeInsets.all(20),
                          height: 100,
                          width: 100,
                          child: Image.asset(
                            AllData.image[widget.imgIndex],
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        if(widget.imgIndex<AllData.image.length-1)
                        {
                          setState(() {
                            widget.imgIndex++;
                          });
                          pageController.jumpToPage(widget.imgIndex);
                        }
                      },
                      child: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: Text('Hint'),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    setState(() {
                                      Navigator.pop(context);
                                    });
                                  },
                                  child: Text('Ok'),
                                ),
                              ],
                            );
                          },
                        );
                      },
                      child: Container(
                        margin: EdgeInsets.all(10),
                        height: 50,
                        width: 150,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.zero,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.lightbulb_rounded,
                              color: Colors.white,
                            ),
                            SizedBox(width: 0),
                            Text(
                              'Use hints',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        if(data.cnt>0)
                        {
                          data.cnt--;
                          data.imgList[data.cnt] = "";
                          data.visibleList.removeAt(data.cnt);
                        }
                        setState(() {});
                      },
                      child: Container(
                        margin: EdgeInsets.all(10),
                        height: 50,
                        width: 100,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.zero,
                        ),
                        child: Icon(
                          Icons.arrow_back_outlined,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        for(int i=0; i<data.imgList.length; i++)
                        {
                          data.imgList[i] = "";
                        }
                        data.visibleList.clear();
                        data.cnt = 0;
                        setState(() {});
                      },
                      child: Container(
                        margin: EdgeInsets.all(10),
                        height: 50,
                        width: 100,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.zero,
                        ),
                        child: Icon(
                          Icons.close,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child:(isWin)
                      ? Container(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${data.imgName}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 30,
                            color: Colors.black,
                          ),
                        ),
                        Container(
                          height: 150,
                          width: 300,
                          margin: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                              bottomLeft: Radius.circular(20),
                              bottomRight: Radius.circular(20),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              'Complete The Level',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ) : Column(
                    children: [
                      Expanded(
                        child: InkWell(
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: data.imgName!.length,
                            itemBuilder: (context, index) {
                              return Center(
                                child: InkWell(
                                  onTap: () {
                                    data.visibleList[index]="";
                                    data.imgList[index]="";
                                    setState(() {});
                                  },
                                  child: Container(
                                    height: 50,
                                    width: 50,
                                    color: Colors.black12,
                                    margin: EdgeInsets.all(10),
                                    child: Center(
                                      child: Text(
                                        data.imgList[index],
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.all(10),
                          height: 200,
                          child: GridView.builder(
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 7,
                            ),
                            itemCount: data.optionList.length,
                            itemBuilder: (context, index) {
                              return Visibility(
                                visible: !data.visibleList.contains(index),
                                child: InkWell(
                                  onTap: () async {
                                    for(int i=0;i<data.imgList.length;i++)
                                    {
                                       if(data.imgList[i]=="")
                                       {
                                         await mytts.speak(data.optionList[index]);
                                             data.imgList[i]=data.optionList[index];
                                             data.visibleList[i]=index;
                                             break;
                                       }
                                    }
                                      if(data.imgList.length==widget.nameOfImg.length &&
                                          data.imgList.toString()==widget.nameOfImg.split('').toString())
                                      {
                                        isWin = true;
                                        Preference.setLogoWinState(widget.levelno,widget.imgIndex);
                                      }
                                    setState(() {});
                                  },
                                  child: Visibility(
                                    visible: !data.visibleList.contains(index),
                                    child: Container(
                                      margin: EdgeInsets.all(5),
                                      height: 50,
                                      width: 50,
                                      color: Colors.grey,
                                      child: Center(
                                        child: Text(
                                          data.optionList[index],
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 20,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> initMusic()
  async {
    await player.setAsset("assets/music.mp3");
    await player.setLoopMode(LoopMode.one);
  }

}
