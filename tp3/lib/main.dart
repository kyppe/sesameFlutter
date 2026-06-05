import 'package:flutter/material.dart';
import 'package:neonpen/neonpen.dart';
import 'package:number_to_word_arabic/number_to_word_arabic.dart';
import 'package:number_to_words_english/number_to_words_english.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  final TextEditingController myController = TextEditingController();
  double _numberFrom = 0.0;
  String displayName = "";
  
  // RTL direction state for reactive interface (L'Interface Réactive)
  TextDirection _textDirection = TextDirection.ltr;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    myController.dispose();
    super.dispose();
  }

  void _onTextChanged(String text) {
    double? val = double.tryParse(text);
    if (val != null) {
      setState(() {
        _numberFrom = val;
      });
    }
  }

  String capitalizeFirstLetter(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  void _convertToEnglish() {
    setState(() {
      String valStr = _numberFrom.toStringAsFixed(2);
      List<String> parts = valStr.split('.');
      int s1 = int.parse(parts[0]);
      int s2 = int.parse(parts[1]);
      
      String eng1 = NumberToWordsEnglish.convert(s1);
      String eng2 = NumberToWordsEnglish.convert(s2);
      
      displayName = "${capitalizeFirstLetter(eng1)} \$ and ${capitalizeFirstLetter(eng2)} Cents";
      _textDirection = TextDirection.ltr;
    });
  }

  void _convertToArabic() {
    setState(() {
      String valStr = _numberFrom.toStringAsFixed(3);
      List<String> parts = valStr.split('.');
      String s1 = parts[0];
      String s2 = parts[1];
      
      String ar1 = Tafqeet.convert(s1);
      String ar2 = Tafqeet.convert(s2);
      
      displayName = "$ar1 دينار و $ar2 مليم";
      _textDirection = TextDirection.rtl;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Currency Converter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Currency Translation'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Neonpen(
                text: const Text(
                  'W',
                  style: TextStyle(fontSize: 60),
                ),
                color: Colors.purple,
                enableLineZiggle: true,
              ),
              const SizedBox(height: 40),
              TextField(
                controller: myController,
                keyboardType: TextInputType.number,
                onChanged: _onTextChanged,
                decoration: const InputDecoration(
                  labelText: 'Enter number',
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green, width: 2.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2.0),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
                    onPressed: _convertToEnglish,
                    child: const Text('English', style: TextStyle(color: Colors.white)),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow),
                    onPressed: _convertToArabic,
                    child: const Text('Arabe', style: TextStyle(color: Colors.black)),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              Directionality(
                textDirection: _textDirection,
                child: Text(
                  displayName,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
