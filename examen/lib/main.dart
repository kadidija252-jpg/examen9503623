import 'package:flutter/material.dart';
import 'etudiant.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestion Étudiants',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<Etudiant> liste = [
  
  Etudiant(1, "Diakité", "Kadidiatou", "TSECO", 18.5),
  Etudiant(2, "Traoré", "Issa", "TSECO", 12),
  Etudiant(3, "Coulibaly", "Awa", "TSECO", 9),
  Etudiant(1, "Dicko", "Amadou Baba", "TSECO", 15.5),
  Etudiant(2, "Doumbia", "Mariam", "TSECO", 11),
  Etudiant(3, "Diallo", "Fanta", "TSECO", 17),
  Etudiant(1, "Sho", "Bintou", "TSECO", 11.5),
  Etudiant(2, "Sissoko", "Nana", "TSECO", 15),
  Etudiant(3, "Diarra", "Sadio", "TSECO", 2),
  Etudiant(1, "Sy", "Zeynab", "TSECO", 14.5),
  Etudiant(2, "Sanogo", "Zahara", "TSECO", 13),
  Etudiant(3, "Sidibe", "Nafissa", "TSECO", 7),
  Etudiant(1, "Keita", "Fatoumata", "TSECO", 11.5),
  Etudiant(2, "Tchedre", "Fatima", "TSECO", 12),
  Etudiant(3, "Samake", "Mata", "TSECO", 7),
  Etudiant(1, "Dembele", "Bijou", "TSECO", 8.5),
  Etudiant(2, "Togola", "Tata", "TSECO", 14),
  Etudiant(3, "Diakite", "Mamadou", "TSECO", 7),

];

  // ====== CALCULS ======

  double moyenneGenerale() {
    if (liste.isEmpty) return 0;
    double somme = 0;
    for (var e in liste) {
      somme += e.note;
    }
    return somme / liste.length;
  }

  double meilleureNote() {
    if (liste.isEmpty) return 0;
    double max = liste[0].note;
    for (var e in liste) {
      if (e.note > max) max = e.note;
    }
    return max;
  }

  double plusFaibleNote() {
    if (liste.isEmpty) return 0;
    double min = liste[0].note;
    for (var e in liste) {
      if (e.note < min) min = e.note;
    }
    return min;
  }

  int nombreAdmis() {
    int c = 0;
    for (var e in liste) {
      if (e.note >= 10) c++;
    }
    return c;
  }

  int nombreAjournes() {
    int c = 0;
    for (var e in liste) {
      if (e.note < 10) c++;
    }
    return c;
  }

  // ===== AJOUT =====

  void ajouterEtudiant() {
    setState(() {
      liste.add(Etudiant(
        liste.length + 1,
        "Nom",
        "Prenom",
        "Classe",
        10,
      ));
    });
  }

  // ===== SUPPRESSION =====
  void supprimerEtudiant(int index) {
    setState(() {
      liste.removeAt(index);
    });
  }

  // ===== RECHERCHE =====
  List<Etudiant> rechercher(String mot) {
    List<Etudiant> result = [];
    for (var e in liste) {
      if (e.nom.toLowerCase().contains(mot.toLowerCase()) ||
          e.numero.toString() == mot) {
        result.add(e);
      }
    }
    return result;
  }

  // ===== UI =====

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestion des Étudiants"),
        backgroundColor: Colors.deepPurple,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: ajouterEtudiant,
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [

          // ===== LISTE =====
          Expanded(
            child: ListView.builder(
              itemCount: liste.length,
              itemBuilder: (context, index) {
                final e = liste[index];
                return Card(
                  child: ListTile(
                    title: Text("${e.nom} ${e.prenom}"),
                    subtitle: Text("Classe: ${e.classe} | Note: ${e.note}"),
                    leading: CircleAvatar(child: Text("${e.numero}")),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => supprimerEtudiant(index),
                    ),
                  ),
                );
              },
            ),
          ),

          // ===== STATISTIQUES =====
          Container(
            padding: const EdgeInsets.all(10),
            color: Colors.grey[200],
            child: Column(
              children: [
                Text("Moyenne générale : ${moyenneGenerale().toStringAsFixed(2)}"),
                Text("Meilleure note : ${meilleureNote()}"),
                Text("Plus faible note : ${plusFaibleNote()}"),
                Text("Admis : ${nombreAdmis()}"),
                Text("Ajournés : ${nombreAjournes()}"),
              ],
            ),
          )
        ],
      ),
    );
  }
}
