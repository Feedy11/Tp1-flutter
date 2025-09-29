import 'package:flutter/material.dart';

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
        // QUESTION 13: Modification de la couleur primaire en vert
        // Remplacer deepPurple par green pour avoir une palette verte
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        primarySwatch: Colors.green, // ← Réponse Question 13: Couleur primaire verte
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

// Q 14: Classe d'état modifiée avec WidgetsBindingObserver
class _MyHomePageState extends State<MyHomePage> with WidgetsBindingObserver {
  int _counter = 0;
  String message = "Hello Feeeeeddddyyyy"; //Q14:message "Hello"

  // Fonction pour surveiller les changements d'état de l'application
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    print('state = $state');
  }

  // Initialisation avec l'observer pour détecter les changements d'état
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  // Nettoyage lors de la destruction du widget
  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // Q14: Fonction modifiée pour décrémenter
  void _decrementCounter() {
    setState(() {
      _counter--; 
      message = "Hello Feedy  $_counter"; 
    });
  }

  
  void _incrementCounter() {
    setState(() {
      _counter++;
      message = "Hello Feedy $_counter";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Q 14: Affichage du message "Hello"
            Text(
              message, // ← Q14: Affichage du message
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 20), // Espacement entre les textes
            const Text(
              'Valeur du compteur:',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Bouton de décrémentation
          FloatingActionButton(
            onPressed: _decrementCounter,
            tooltip: 'Decrement',
            heroTag: "decrement", // Nécessaire pour éviter les conflits entre FAB
            backgroundColor: Colors.red,
            child: const Icon(Icons.exposure_minus_1), //14: Icône spécifique
          ),
          // Bouton d'incrémentation
          FloatingActionButton(
            onPressed: _incrementCounter,
            tooltip: 'Increment',
            heroTag: "increment", // Nécessaire pour éviter les conflits entre FAB
            backgroundColor: Colors.green,
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}