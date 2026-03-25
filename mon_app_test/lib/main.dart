import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const MaterialApp(
    home: SplashScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

// --- 1. SPLASH SCREEN (Écran de démarrage) ---
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Attend 3 secondes puis remplace l'écran par la LoginPage
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.orange,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.home_work_rounded, size: 100, color: Colors.white),
            SizedBox(height: 20),
            Text(
              "HomeHub",
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            SizedBox(height: 20),
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}

// --- 2. LOGIN PAGE (Page de connexion) ---
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const Icon(Icons.account_circle, size: 80, color: Colors.orange),
                const SizedBox(height: 10),
                const Text("Connexion", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 30),
                TextFormField(
                  decoration: const InputDecoration(labelText: "Email", border: OutlineInputBorder(), filled: true, fillColor: Colors.white),
                  validator: (value) => value!.isEmpty ? "L'email est requis" : null,
                ),
                const SizedBox(height: 15),
                TextFormField(
                  obscureText: true,
                  decoration: const InputDecoration(labelText: "Mot de passe", border: OutlineInputBorder(), filled: true, fillColor: Colors.white),
                  validator: (value) => value!.length < 6 ? "Minimum 6 caractères" : null,
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
                    }
                  },
                  child: const Text("SE CONNECTER"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --- 3. HOME PAGE (Tableau de bord) ---
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("HomeHub Dashboard"), backgroundColor: Colors.orange),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          children: [
            _buildCard(context, Icons.cleaning_services, "Tâches", Colors.blue, const TasksPage()),
            _buildCard(context, Icons.euro, "Dépenses", Colors.green, null),
            _buildCard(context, Icons.shopping_cart, "Courses", Colors.purple, null),
            _buildCard(context, Icons.group, "Colocs", Colors.red, null),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(BuildContext context, IconData icon, String title, Color color, Widget? page) {
    return Card(
      elevation: 3,
      child: InkWell(
        onTap: () {
          if (page != null) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => page));
          }
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 45, color: color),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

// --- 4. TASKS PAGE (Liste des tâches) ---
class TasksPage extends StatelessWidget {
  const TasksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tâches de la coloc"), backgroundColor: Colors.blue),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.check_box_outline_blank),
            title: Text("Sortir les poubelles"),
            subtitle: Text("Assigné à : Rahma"),
          ),
          ListTile(
            leading: Icon(Icons.check_box, color: Colors.green),
            title: Text("Nettoyer le salon"),
            subtitle: Text("Fait par : Marc"),
          ),
        ],
      ),
    );
  }
}