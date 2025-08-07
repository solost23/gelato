import 'package:flutter/material.dart'; 

Widget Card2Screen() {
  return Container(
    // Container 的默认行为就是填满父级提供的约束
    // 你可以添加颜色和内边距来模拟 Card 的效果
    color: Colors.white,
    padding: const EdgeInsets.all(20),
    child: const Column(
      // 移除 mainAxisSize: MainAxisSize.min，让 Column 默认填满父容器
      crossAxisAlignment: CrossAxisAlignment.stretch, // 让子 widget 宽度拉伸
      mainAxisAlignment: MainAxisAlignment.center, // 垂直居中
      children: [
        Text('这是第二张卡片页面', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
        SizedBox(height: 10),
        Text('点击屏幕任意位置可切换到上一页', textAlign: TextAlign.center),
      ],
    ),
  );
}
