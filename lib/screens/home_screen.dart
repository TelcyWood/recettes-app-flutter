import 'package:flutter/material.dart';
import 'recettes_screen.dart';
import 'add_recette_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final List<Widget> pages = [
    Container(), // Placeholder pou Accueil
    const RecettesScreen(),
    const AddRecetteScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    // Lis imaj pou carousel / PageView
    final List<String> slides = List.generate(
      9,
          (index) => 'assets/images/slide${index + 1}.jpg',
    );

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Row(
          children: [
            Image.asset('assets/images/logo.png', width: 40, height: 40),
            const SizedBox(width: 10),
            const Text("K-Bena"),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  title: const Text("Déconnexion"),
                  content: const Text(
                      "Voulez-vous vraiment vous déconnecter ?"),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Non")),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const LoginScreen()),
                        );
                      },
                      child: const Text("Oui"),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: currentIndex == 0
          ? SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            const Text(
              "Bienvenue sur K-Bena",
              style: TextStyle(
                  fontSize: 25, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 70),
            const Text(
              "Découvrez et ajoutez vos recettes facilement !",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20),
            ),
            // PageView pou carousel san CarouselSlider
            SizedBox(
              height: 350,
              child: PageView.builder(
                controller: PageController(viewportFraction: 0.8),
                itemCount: slides.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        slides[index],
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 30),

          ],
        ),
      )
          : pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: "Accueil"),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "Recettes"),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Ajouter"),
        ],
      ),
    );
  }
}
