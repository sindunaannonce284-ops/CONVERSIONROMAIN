import 'dart:io';
int romainVersArabe(String romain) {
  Map<String, int> valeurs = {
    'I': 1,
    'V': 5,
    'X': 10,
    'L': 50,
    'C': 100,
    'D': 500,
    'M': 1000,
  };

  int total = 0;
  for (int i = 0; i < romain.length; i++) {
    int valeurActuelle = valeurs[romain[i]]!;
    int valeurSuivante = 0;

    if (i + 1 < romain.length) {
      valeurSuivante = valeurs[romain[i + 1]]!;
    }

    if (valeurActuelle < valeurSuivante) {
      total -= valeurActuelle;
    } else {
      total += valeurActuelle;
    }
  }

  return total;
}

String arabeVersRomain(int nombre) {
  if (nombre < 1 || nombre > 3999) {
    return "Nombre hors limite (1-3999)";
  }

  List<int> valeurs = [
    1000, 900, 500, 400,
    100, 90, 50, 40,
    10, 9, 5, 4, 1
  ];

  List<String> symboles = [
    "M", "CM", "D", "CD",
    "C", "XC", "L", "XL",
    "X", "IX", "V", "IV", "I"
  ];

  String resultat = "";
  for (int i = 0; i < valeurs.length; i++) {
    while (nombre >= valeurs[i]) {
      resultat += symboles[i];
      nombre -= valeurs[i];
    }
  }

  return resultat;
}
void main() {
  print("=== Convertisseur Romain ↔ Arabe ===");
  print("1 : Romain → Arabe");
  print("2 : Arabe → Romain");
  stdout.write("Choisissez une option (1 ou 2) : ");

  String? choix = stdin.readLineSync();

  if (choix == "1") {
    stdout.write("Entrez un chiffre romain : ");
    String? romain = stdin.readLineSync();
    if (romain != null) {
      int resultat = romainVersArabe(romain.toUpperCase());
      print("Résultat : $resultat");
    }
  } else if (choix == "2") {
    stdout.write("Entrez un nombre (1 - 3999) : ");
    String? arabeInput = stdin.readLineSync();
    if (arabeInput != null) {
      int nombre = int.parse(arabeInput);
      String resultat = arabeVersRomain(nombre);
      print("Résultat : $resultat");
    }
  } else {
    print("Option invalide.");
  }
}


