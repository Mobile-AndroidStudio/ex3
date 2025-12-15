import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Compteur Interactif',
      home: const CounterPage(),
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _asciiCounter = 65; // ASCII de 'A'
  int _value = 0;

  /// Convertir ASCII → caractère
  String get _char => String.fromCharCode(_asciiCounter);

  ///  Couleur du texte ASCII
  Color getAsciiColor() {
    if (_char.toLowerCase().contains(RegExp(r'[aeiou]'))) {
      // Règle personnalisée : voyelles en bleu
      return Colors.blue;
    } else if (_char == _char.toUpperCase() &&
        RegExp(r'[A-Z]').hasMatch(_char)) {
      return Colors.green; // Majuscule
    } else if (_char == _char.toLowerCase() &&
        RegExp(r'[a-z]').hasMatch(_char)) {
      return Colors.orange; // Minuscule
    } else {
      return Colors.purple; // Autres caractères
    }
  }

  ///  Couleur du compteur numérique
  Color getNumberColor() {
    if (_value > 0) return Colors.green;
    if (_value < 0) return Colors.red;
    return Colors.black;
  }

  /// Alerte limites ASCII
  void showAsciiAlert() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Limite atteinte'),
        content: const Text('Valeur ASCII limitée entre 65 et 122'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Compteur Interactif'),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            /// LIGNE ASCII
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  // Icône choisie pour symboliser une décrémentation claire
                  onPressed: () {
                    if (_asciiCounter > 65) {
                      setState(() => _asciiCounter--);
                    } else {
                      showAsciiAlert();
                    }
                  },
                ),
                Column(
                  children: [
                    Text(
                      'ASCII : $_asciiCounter',
                      style: const TextStyle(fontSize: 20),
                    ),
                    Text(
                      _char,
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: getAsciiColor(),
                      ),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  // Icône choisie pour symboliser une incrémentation claire
                  onPressed: () {
                    if (_asciiCounter < 122) {
                      setState(() => _asciiCounter++);
                    } else {
                      showAsciiAlert();
                    }
                  },
                ),
              ],
            ),

            const SizedBox(height: 40),

            /// LIGNE NUMÉRIQUE
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_downward),
                  // Flèche vers le bas pour diminuer la valeur
                  onPressed: _value <= -10
                      ? null
                      : () => setState(() => _value--),
                ),
                Text(
                  '$_value',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: getNumberColor(),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_upward),
                  // Flèche vers le haut pour augmenter la valeur
                  onPressed: _value >= 10
                      ? null
                      : () => setState(() => _value++),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
