import 'package:flutter/material.dart';
import 'screen/redacteurInterface.dart';

void main() {
  runApp(const MonAppli());
}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine',
      debugShowCheckedModeBanner: false,
      home: const PageAccueil(),
    );
  }
}

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Magazine Infos'),
        backgroundColor: Colors.pink,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            // Action à effectuer lors du clic sur l'icône de menu
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Action à effectuer lors du clic sur l'icône de recherche
            },
          ),
        ],
       
      ),
      body: ListView(
        children: [
          Container(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
              Image(
                image: AssetImage('assets/images/magazineInfo.jpg',
                ),
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
              ),

              const PartieTitre(),
              const PartieText(),
              const PartieIcon(),
              const PartieRubriques(),
              ],
            ),
         )
        ]
      ),
      
      floatingActionButton: FloatingActionButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const RedacteurInterface(),
      ),
    );
  },
  backgroundColor: const Color.fromARGB(255, 246, 59, 121),
  child: const Text(
    "editors",
    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
  ),
),

    );
  }
}

class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bienvenue au Magazine Infos',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Votre Magazine d\'Infos, votre source d\'inspiration quotidienne.',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.normal,
              color: Colors.grey[700],
            ),
          ),
        ],
        
      ),
    );
  }
}

class PartieText extends StatelessWidget {
  const PartieText({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      child: Text(
        'Découvrez les dernières tendances, les actualités et les histoires inspirantes qui font le monde aujourd\'hui. Notre magazine est conçu pour vous tenir informé et vous divertir.',
        style: TextStyle(
          fontSize: 16,
          color: Colors.black,
        ),
      ),
    );
  }
}

class PartieIcon extends StatelessWidget {
  const PartieIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            child: Column(
              children: [
                Icon(Icons.phone, color: Colors.pinkAccent),
                SizedBox(height: 5),
                Text('TEL', style: TextStyle(color: Colors.pinkAccent)),
              ],
            ),
          ),
          SizedBox(width: 40),
          Container(
            child:  Column(
              children: [
                Icon(Icons.email, color: Colors.pinkAccent),
                SizedBox(height: 5),
                Text('MAIL', style: TextStyle(color: Colors.pinkAccent)),
              ],
            ),
          ),
          SizedBox(width: 40),
          Container(
            child:  Column(
              children: [
                Icon(Icons.share, color: Colors.pinkAccent),
                SizedBox(height: 5),
                Text('PARTAGER', style: TextStyle(color: Colors.pinkAccent)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PartieRubriques extends StatelessWidget {
  const PartieRubriques({super.key});


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image(
              image: AssetImage('assets/images/rubrique1.jpg'),
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),

          SizedBox(width: 20),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image(
              image: AssetImage('assets/images/rubrique2.jpg'),
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}