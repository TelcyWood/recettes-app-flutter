import 'package:flutter/material.dart';

class RecetteCard extends StatelessWidget {
  final Map<String, String> recette;
  final VoidCallback onDelete;

  const RecetteCard({super.key, required this.recette, required this.onDelete});

  void _showDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (_) {
        return DraggableScrollableSheet(
          expand: false,
          builder: (_, controller) {
            return SingleChildScrollView(
              controller: controller,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        recette['image']!,
                        width: double.infinity,
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      recette['nom']!,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text("Temps: ${recette['temps']}"),
                    const SizedBox(height: 20),
                    const Text("Ingrédients:", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(recette['ingredients']!),
                    const SizedBox(height: 20),
                    const Text("Instructions:", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(recette['details']!),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      elevation: 6,
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        onTap: () => _showDetails(context),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            recette['image']!,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(recette['nom']!, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Temps: ${recette['temps']}"),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                title: const Text("Confirmation"),
                content: const Text("Voulez-vous vraiment supprimer cette recette ?"),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(context), child: const Text("Annuler")),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      onDelete();
                    },
                    child: const Text("Supprimer"),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
