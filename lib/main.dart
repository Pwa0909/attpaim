import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
  final nomeController = TextEditingController();
  final telefoneController = TextEditingController();

  List<Map<String, String>> contatos = [];

  @override
  void initState() {
    super.initState();
    carregarContatos();
  }

  Future<void> carregarContatos() async {
    SharedPreferences prefs =
        await SharedPreferences.getInstance();

    List<String>? lista =
        prefs.getStringList('contatos');

    if (lista != null) {
      contatos = lista
          .map((item) => Map<String, String>.from(
                jsonDecode(item),
              ))
          .toList();
    }
  }

  Future<void> salvarContato() async {
    String nome = nomeController.text.trim();
    String telefone = telefoneController.text.trim();

    if (nome.isEmpty || telefone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Preencha todos os campos',
          ),
        ),
      );
      return;
    }

    contatos.add({
      'nome': nome,
      'telefone': telefone,
    });

    SharedPreferences prefs =
        await SharedPreferences.getInstance();

    List<String> lista = contatos
        .map((contato) => jsonEncode(contato))
        .toList();

    await prefs.setStringList(
      'contatos',
      lista,
    );

    nomeController.clear();
    telefoneController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Contato salvo!'),
      ),
    );
  }

  Future<void> listarContatos() async {
    SharedPreferences prefs =
        await SharedPreferences.getInstance();

    List<String>? lista =
        prefs.getStringList('contatos');

    print('===== CONTATOS =====');

    if (lista == null || lista.isEmpty) {
      print('Nenhum contato cadastrado');
      return;
    }

    for (String item in lista) {
      Map<String, dynamic> contato =
          jsonDecode(item);

      print(
        'Nome: ${contato['nome']} - Telefone: ${contato['telefone']}',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agenda'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nomeController,
              decoration: const InputDecoration(
                labelText: 'Nome',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: telefoneController,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: const InputDecoration(
                labelText: 'Telefone',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: salvarContato,
                  child: const Text('Inserir'),
                ),
                ElevatedButton(
                  onPressed: listarContatos,
                  child: const Text('Listar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}