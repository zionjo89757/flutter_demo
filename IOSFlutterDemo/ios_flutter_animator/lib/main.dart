import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Tab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const FlutterHomePage(),
    );
  }
}

class FlutterHomePage extends StatefulWidget {
  const FlutterHomePage({super.key});

  @override
  State<FlutterHomePage> createState() => _FlutterHomePageState();
}

class _FlutterHomePageState extends State<FlutterHomePage>
    with TickerProviderStateMixin {  // 添加 TickerProviderStateMixin
    
  static const platform = MethodChannel('com.example/tab_switch');
  int _counter = 0;
  
  // 动画控制器
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    // 初始化旋转动画控制器
    _rotationController = AnimationController(
      duration: const Duration(seconds: 2),  // 旋转一圈的时间
      vsync: this,
    )..repeat();  // 无限循环旋转
  }

  @override
  void dispose() {
    _rotationController.dispose();  // 释放资源
    super.dispose();
  }

  Future<void> _switchToNativeTab() async {
    try {
      await platform.invokeMethod('switchToNativeTab');
    } on PlatformException catch (e) {
      debugPrint('切换失败: ${e.message}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter 页面'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ✅ 持续旋转的图标
            RotationTransition(
              turns: _rotationController,
              child: const Icon(
                Icons.flutter_dash,
                size: 80,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              '这是嵌入的 Flutter 页面',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              '点击了 $_counter 次',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () => setState(() => _counter++),
              icon: const Icon(Icons.add),
              label: const Text('增加计数'),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _switchToNativeTab,
              icon: const Icon(Icons.arrow_back_ios),
              label: const Text('返回原生首页'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}