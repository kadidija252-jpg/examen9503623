class Etudiant {
  int numero;
  String nom,prenom,classe;
  double note;

  Etudiant(this.numero, this.nom, this.prenom, this.classe, this.note);

  @override
  String toString() {
    return "$numero | $nom $prenom | Classe: $classe | Note: $note";
  }
}
