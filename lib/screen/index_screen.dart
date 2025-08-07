import 'package:flutter/material.dart';

import 'package:gelato/screen/video_screen.dart';
import 'package:gelato/screen/login_screen.dart'; 

import 'package:gelato/screen/card1_screen.dart'; 
import 'package:gelato/screen/card2_screen.dart'; 

class IndexScreen extends StatefulWidget {
  const IndexScreen({super.key}); 

  @override
  State<IndexScreen> createState() => _IndexScreenState(); 
}

class _IndexScreenState extends State<IndexScreen> {
  @override 
  Widget build(BuildContext ctx) {
    return Scaffold(
      body: _buildPage(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _navigateTo,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library), 
            label: '业务', 
          ), 
          BottomNavigationBarItem(
            icon: Icon(Icons.apps), 
            label: '运维', 
          ), 
        ], 
      ),
    ); 
  }

  Widget _buildPage() {
    switch (_currentIndex) {
      case 0:
        return Scaffold(
          backgroundColor: Colors.black, 
          body: Stack(
                  children: <Widget>[
                    // 业务视频
                    VideoScreen(
                      url: 'https://coffee.htcbot.com/videos/ice_cream.mp4' 
                    ), 

                    // 业务卡片
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: FractionallySizedBox(
                        heightFactor: 0.4, // 这里设置高度为屏幕的 30%
                        widthFactor: 1,
                        child: GestureDetector(
                          onTap: _showNextPage,
                          behavior: HitTestBehavior.translucent,
                          child: _buildCardPage(),
                        ),
                      ),
                    ), 
                  ], 
                ),  
        ); 
      case 1:
        // return const Center(
        //   child: Text('运维页面'),
        // ); 
        return LoginScreen(); 
      default:
        return const Center(
          child: Text('未知页面'),
        ); 
    }
  }

  // 0-videoscreen 1-otherscreen
  int _currentIndex = 0;

  void _navigateTo(int index) {
    setState(() {
      _currentIndex = index;
    }); 
  }

  int _currentPageIndex = 0;

  // 页面切换
  void _showNextPage() {
    setState(() {
      // 两张卡片在0和1之间切换
      _currentPageIndex = (_currentPageIndex + 1) % 2; 
    });
  }

  Widget _buildCardPage() {
    if (_currentPageIndex == 0) {
      return Card1Screen(); 
    } else {
      return Card2Screen(); 
    }
  }
}
