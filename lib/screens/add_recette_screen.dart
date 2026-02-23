import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';

class AddRecetteScreen extends StatefulWidget {
  const AddRecetteScreen({super.key});

  @override
  State<AddRecetteScreen> createState() => _AddRecetteScreenState();
}

class _AddRecetteScreenState extends State<AddRecetteScreen> {
  final TextEditingController nomController = TextEditingController();
  final TextEditingController ingredientsController = TextEditingController();
  final TextEditingController tempsController = TextEditingController();
  final TextEditingController detailsController = TextEditingController();

  String? selectedImage;

  @override
  Widget build(BuildContext context) {
    final List<String> slides = List.generate(12, (index) => 'assets/images/slide${index + 1}.jpg');

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextField(controller: nomController, label: "Nom de la recette"),
          const SizedBox(height: 15),
          CustomTextField(controller: ingredientsController, label: "Ingrédients", maxLines: 3),
          const SizedBox(height: 15),
          CustomTextField(controller: tempsController, label: "Temps de cuisson"),
          const SizedBox(height: 15),
          CustomTextField(controller: detailsController, label: "Détails / Instructions", maxLines: 4),
          const SizedBox(height: 20),
          const Text("Choisissez une image:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: slides.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemBuilder: (context, index) {
              final image = slides[index];
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedImage = image;
                  });
                },
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(image, fit: BoxFit.cover, width: double.infinity, height: double.infinity),
                    ),
                    if (selectedImage == image)
                      const Positioned(
                        top: 5,
                        right: 5,
                        child: CircleAvatar(
                          radius: 12,
                          backgroundColor: Colors.green,
                          child: Icon(Icons.check, color: Colors.white, size: 16),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 30),
          CustomButton(
            text: "Ajouter la recette",
            onPressed: () {
              if (nomController.text.isEmpty ||
                  ingredientsController.text.isEmpty ||
                  tempsController.text.isEmpty ||
                  detailsController.text.isEmpty ||
                  selectedImage == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Veuillez remplir tous les champs et choisir une image.")),
                );
                return;
              }
              setState(() {
                recettes.add({
                  "nom": nomController.text,
                  "ingredients": ingredientsController.text,
                  "temps": tempsController.text,
                  "details": detailsController.text,
                  "image": selectedImage!,
                });
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Recette ajoutée avec succès !")),
              );
              nomController.clear();
              ingredientsController.clear();
              tempsController.clear();
              detailsController.clear();
              setState(() {
                selectedImage = null;
              });
            },
          ),
        ],
      ),
    );
  }
}
