import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Agenda',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),

      home: const MyHomePage(
        title: 'Agenda',
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({
    super.key,
    required this.title,
  });

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  // Controllers
  final TextEditingController nomeController =
      TextEditingController();

  final TextEditingController telefoneController =
      TextEditingController();

  // Lista de contatos
  List<Map<String, String>> contatos = [];

  // Inserir contato
  void inserirContato() {

    String nome = nomeController.text;
    String telefone = telefoneController.text;

    if (nome.isNotEmpty && telefone.isNotEmpty) {

      setState(() {

        contatos.add({
          "nome": nome,
          "telefone": telefone,
        });

      });

      nomeController.clear();
      telefoneController.clear();
    }
  }

  // Listar contatos
  void listarContatos() {

    showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          title: const Text(
            "Lista de Contatos",
          ),

          content: SizedBox(

            width: double.maxFinite,

            child: contatos.isEmpty

                ? const Text(
                    "Nenhum contato cadastrado",
                  )

                : ListView.builder(

                    shrinkWrap: true,

                    itemCount: contatos.length,

                    itemBuilder: (context, index) {

                      return ListTile(

                        leading: const Icon(
                          Icons.person,
                        ),

                        title: Text(
                          contatos[index]["nome"]!,
                        ),

                        subtitle: Text(
                          contatos[index]["telefone"]!,
                        ),
                      );
                    },
                  ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        backgroundColor:
            Theme.of(context)
                .colorScheme
                .inversePrimary,

        title: Text(widget.title),
      ),

      body: Padding(

        padding: const EdgeInsets.all(16),

        child: Column(

          children: [

            // Campo nome
            TextField(

              controller: nomeController,

              decoration: const InputDecoration(

                labelText: "Nome",

                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // Campo telefone
            TextField(

              controller: telefoneController,

              keyboardType: TextInputType.number,

              // SOMENTE NÚMEROS
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],

              decoration: const InputDecoration(

                labelText: "Telefone",

                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 24),

            // Botões
            Row(

              mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,

              children: [

                ElevatedButton.icon(

                  onPressed: inserirContato,

                  icon: const Icon(
                    Icons.save,
                  ),

                  label: const Text(
                    "Inserir",
                  ),
                ),

                ElevatedButton.icon(

                  onPressed: listarContatos,

                  icon: const Icon(
                    Icons.list,
                  ),

                  label: const Text(
                    "Listar",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}