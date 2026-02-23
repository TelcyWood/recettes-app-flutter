import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../widgets/recette_card.dart';

class RecettesScreen extends StatefulWidget {
  const RecettesScreen({super.key});

  @override
  State<RecettesScreen> createState() => _RecettesScreenState();
}

class _RecettesScreenState extends State<RecettesScreen> {
  String recherche = '';

  @override
  Widget build(BuildContext context) {
    final recettesFiltrees = recettes
        .where((r) => r['nom']!.toLowerCase().contains(recherche.toLowerCase()))
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(15),
          child: TextField(
            decoration: InputDecoration(
              labelText: "Rechercher une recette",
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
            ),
            onChanged: (value) {
              setState(() {
                recherche = value;
              });
            },
          ),
        ),
        Expanded(
          child: recettesFiltrees.isEmpty
              ? const Center(child: Text("Aucune recette disponible", style: TextStyle(fontSize: 18)))
              : ListView.builder(
            itemCount: recettesFiltrees.length,
            itemBuilder: (context, index) {
              final recette = recettesFiltrees[index];
              return RecetteCard(
                recette: recette,
                onDelete: () {
                  setState(() {
                    recettes.remove(recette);
                  });
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
