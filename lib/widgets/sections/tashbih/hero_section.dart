import 'package:flutter/material.dart';
import 'package:tasbih_counter/widgets/spaced_title.dart';
import 'dart:async';

import '../../../conts/app_text_style.dart';
import '../../gradient_switch.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  bool isSwitched = false;
  int _second = 0;
  Timer? _timer;
  int _counter = 0;
  int _isStop = 1;
  int _minute = 0;
  int _hour = 0;
  bool _firstTimeVisit = true;

  void _startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _second++;
        _isStop = 0;
        isSwitched = true;

        if (_second == 60) {
          _minute++;
          _second = 0;
          _timer?.cancel();
          _startTimer();
        } else if (_minute == 60) {
          _hour++;
          _minute = 0;
        }
      });
    });
  }

  void _resetTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _second = 0;
        _minute = 0;
        _hour = 0;
        _counter = 0;
        isSwitched = false;
        _isStop = 1;
      });
    });
  }

  void _stopTimer() {
    setState(() {
      _isStop = 1;
    });
    _timer?.cancel();
  }

  void _tasbihCounter() {
    setState(() {
      _counter++;
    });
  }

  void _playCounter() {
    setState(() {
      if (_firstTimeVisit == true) {
        isSwitched = true;
        _startTimer();
        _firstTimeVisit = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    String formatCount(int value) {
      return _second > 9 ? '$_second' : '0$_second';
    }

    String formatMinute(int value) {
      return _minute > 9 ? '$_minute' : '0$_minute';
    }

    String formatHour(int value) {
      return _hour > 9 ? '$_hour' : '0$_hour';
    }

    return Column(
      children: [
        Container(
          margin: EdgeInsets.symmetric(vertical: 20, horizontal: 16),

          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 44, horizontal: 60),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: AssetImage("assets/images/timing_card.png"),
                fit: BoxFit.fill,
              ),
            ),

            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 23),
              child: Column(
                children: [
                  SpacedTitle(title: 'الله أكبر', titleTextStyle: AppTextStyle.titleWhite20w700, height: 35,),

                  Container(
                    padding: EdgeInsets.symmetric(vertical: 3, horizontal: 5),
                    decoration: BoxDecoration(
                      color: Color(0xFFFFFFFF).withValues(alpha: 65),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      '${formatHour(_hour)}:${formatMinute(_minute)}:${formatCount(_second)}',
                      style: AppTextStyle.textViolet14w700,
                    ),
                  ),
                  SizedBox(height: 38),

                  SpacedTitle(title: 'Tasbih Counter', titleTextStyle: AppTextStyle.titleWhite20w700, height: 35,),
                  SpacedTitle(title: _counter > 9 ? '$_counter' : '0$_counter'.toString(), titleTextStyle: AppTextStyle.textWhite20w700, height: 35,),

                  GradientSwitch(
                    value: isSwitched,
                    onChanged: (val) {
                      _playCounter();
                      _isStop == 0
                          ? setState(() {
                              _tasbihCounter();
                            })
                          : null;
                    },
                  ),
                  SizedBox(height: 35),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 34,
                    children: [
                      GestureDetector(
                        onTap: () {
                          _resetTimer();
                        },
                        child: Container(
                          width: 50,
                          height: 35,
                          // padding: EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                            image: DecorationImage(
                              image: AssetImage(
                                "assets/icons/refresh_outlined.png",
                              ),
                            ),
                          ),
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          _stopTimer();
                        },
                        child: Container(
                          width: 50,
                          height: 35,
                          padding: EdgeInsets.symmetric(
                            vertical: 6,
                            horizontal: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text("Stop"),
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          _startTimer();
                        },
                        child: Container(
                          width: 50,
                          height: 35,
                          // padding: EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                          ),

                          child: Icon(Icons.pause_outlined),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
