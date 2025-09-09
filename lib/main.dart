import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Import provider
import 'package:chapter_10/provider/counter_privider.dart'; // Import model ของเรา
// ... (คลาส MyApp, MyHomePage, _MyHomePageState ยังคงเหมือนเดิมในตอนนี้) ...




void main() {
  runApp(
    ChangeNotifierProvider( // ห่อ MyApp ด้วย Provider
      create: (context) => CounterProvider(), // สร้างอินสแตนซ์ของ Provider
      child: const MyApp(), // MyApp เป็น child
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Provider Counter Lab',
      theme: ThemeData(
        primarySwatch: Colors.indigo, // เปลี่ยนสี Theme ตามชอบ
      ),
      home: const MyHomePage(title: 'Provider Counter'),
    );
  }
}

// เราจะสร้าง MyHomePage ให้เป็น Stateful ก่อน แล้วค่อย refactor
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
class _MyHomePageState extends State<MyHomePage> {
  void _incrementCounter() {
    setState(() {
    });
  }

  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterProvider>().count;
    final counter2 = context.watch<CounterProvider>().count2;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'You have pushed the button this many times:',
            ),
            Text(
              '$counter', // Use provider value
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const Text(
              'You have pushed the button this many times:',
            ),
            Text(
              '$counter2', // Use provider value
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: context.read<CounterProvider>().increment,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
