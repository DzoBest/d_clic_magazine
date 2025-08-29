import 'package:flutter/material.dart';
import '../models/redacteur.dart';

class RedacteurInterface extends StatefulWidget {
  const RedacteurInterface({super.key});

  @override
  State<RedacteurInterface> createState() => _RedacteurInterfaceState();
}

class _RedacteurInterfaceState extends State<RedacteurInterface> {
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  final DatabaseService _dbService = DatabaseService();
  List<Redacteur> _redacteurs = [];

  // --- État pour savoir si on modifie ou on ajoute ---
  Redacteur? _redacteurEnModification;

  @override
  void initState() {
    super.initState();
    _initialiserDB();
  }

  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _initialiserDB() async {
    await _dbService.initialisation();
    await _loadRedacteurs();
  }

  Future<void> _loadRedacteurs() async {
    final data = await _dbService.getAllRedacteurs();
    if (mounted) {
      setState(() {
        _redacteurs = data;
      });
    }
  }

  // --- Réinitialiser le formulaire ---
  void _reinitialiserFormulaire() {
    _nomController.clear();
    _prenomController.clear();
    _emailController.clear();
    _redacteurEnModification = null; // Retour en mode "ajout"
  }

  // --- Ajouter ou mettre à jour ---
  Future<void> _soumettreFormulaire() async {
    final nom = _nomController.text.trim();
    final prenom = _prenomController.text.trim();
    final email = _emailController.text.trim();

    if (nom.isEmpty || email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Le nom et l'email sont obligatoires")),
      );
      return;
    }

    if (_redacteurEnModification != null) {
      // --- Mise à jour ---
      final redacteur = Redacteur(
        id: _redacteurEnModification!.id,
        nom: nom,
        prenoms: prenom.isNotEmpty ? prenom : null,
        email: email,
      );
      await _dbService.updateRedacteur(redacteur);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Rédacteur mis à jour !")),
      );
    } else {
      // --- Ajout ---
      await _dbService.insertRedacteur(
        Redacteur(
          nom: nom,
          prenoms: prenom.isNotEmpty ? prenom : null,
          email: email,
        ),
      );
    }

    _reinitialiserFormulaire();
    await _loadRedacteurs();
  }

  // --- Supprimer un rédacteur ---
  Future<void> _supprimerRedacteur(int id) async {
    await _dbService.deleteRedacteur(id);
    await _loadRedacteurs();
  }


// --- Modifier un rédacteur (via boîte de dialogue) ---
  void _modifierRedacteur(Redacteur redacteur) {
    // Pré-remplir les contrôleurs
    final nomController = TextEditingController(text: redacteur.nom);
    final prenomController = TextEditingController(text: redacteur.prenoms ?? '');
    final emailController = TextEditingController(text: redacteur.email);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Modifier le Rédacteur"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nomController,
                  decoration: const InputDecoration(
                    labelText: "Nom",
                    prefixIcon: Icon(Icons.person),
                  ),
                  maxLength: 50,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: prenomController,
                  decoration: const InputDecoration(
                    labelText: "Prénom",
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  maxLength: 100,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    prefixIcon: Icon(Icons.email),
                  ),
                  maxLength: 255,
                  keyboardType: TextInputType.emailAddress,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Annuler"),
            ),
            TextButton(
              onPressed: () async {
                final nom = nomController.text.trim();
                final prenom = prenomController.text.trim();
                final email = emailController.text.trim();

                if (nom.isEmpty || email.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text("Le nom et l'email sont obligatoires")),
                  );
                  return;
                }

                final redacteurMisAJour = Redacteur(
                  id: redacteur.id,
                  nom: nom,
                  prenoms: prenom.isNotEmpty ? prenom : null,
                  email: email,
                );

                await _dbService.updateRedacteur(redacteurMisAJour);
                Navigator.pop(context); // Fermer la boîte
                await _loadRedacteurs(); // Recharger la liste

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Rédacteur mis à jour !")),
                );
              },
              child: const Text("Enregistrer"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text(
          _redacteurEnModification != null ? "Modifier Rédacteur" : "Gestion des Rédacteurs",
        ),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Formulaire dans une carte
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              elevation: 6,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    TextField(
                      controller: _nomController,
                      decoration: InputDecoration(
                        labelText: "Nom",
                        prefixIcon: const Icon(Icons.person),
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      maxLength: 6,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _prenomController,
                      maxLength: 7,
                      decoration: InputDecoration(
                        labelText: "Prénom",
                        prefixIcon: const Icon(Icons.person_outline),
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        labelText: "Email",
                        prefixIcon: const Icon(Icons.email),
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pinkAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 20,
                        ),
                        elevation: 4,
                      ),
                      onPressed: _soumettreFormulaire,
                      icon: Icon(
                        _redacteurEnModification != null ? Icons.update : Icons.add,
                        color: Colors.white,
                      ),
                      label: Text(
                        _redacteurEnModification != null
                            ? "Mettre à jour"
                            : "Ajouter un Rédacteur",
                        style: const TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                    if (_redacteurEnModification != null)
                      TextButton(
                        onPressed: _reinitialiserFormulaire,
                        child: const Text("Annuler la modification"),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Liste des rédacteurs
            Expanded(
              child: _redacteurs.isEmpty
                  ? const Center(
                      child: Text(
                        "Aucun rédacteur ajouté",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _redacteurs.length,
                      itemBuilder: (context, index) {
                        final r = _redacteurs[index];
                        return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 3,
                          margin: const EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 4,
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.pinkAccent,
                              child: Text(
                                r.nom.isNotEmpty ? r.nom[0].toUpperCase() : '?',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            title: Text(
                              "${r.nom} ${r.prenoms ?? ''}".trim(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            subtitle: Text(r.email),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Colors.blueAccent,
                                  ),
                                  onPressed: () => _modifierRedacteur(r),
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.redAccent,
                                  ),
                                  onPressed: () => _supprimerRedacteur(r.id!),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}