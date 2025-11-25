import 'package:flutter/material.dart';
import 'package:navigator/page2.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController con1 = TextEditingController();
  TextEditingController con2 = TextEditingController();

  void _sent() {
    setState(() {
      con2.text = con1.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: Container(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              TextField(
                controller: con1,
                decoration: InputDecoration(
                  labelText: 'Enter',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              TextField(
                controller: con2,
                decoration: InputDecoration(
                  hintText: '....',
                  //labelText: '....',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5)),
                ),
                readOnly: true,
              ),
              Container(
                padding: EdgeInsets.all(10),
                child: Row(
                  children: [
                    ElevatedButton(onPressed: _sent, child: Text('ENTER')),
                    ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Page2(
                                  text: con1.text,
                                ),
                              ));
                        },
                        child: const Text(
                          'PAGE2',
                          style: TextStyle(fontSize: 20),
                        )),
                  ],
                ),
              )
            ],
          ),
        ));
  }
}
