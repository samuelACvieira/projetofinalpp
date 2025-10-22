import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class Item {
  int id;
  String nome;
  Item({required this.id, required this.nome});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CRUD Flutter',
      theme: ThemeData(primarySwatch: Colors.blue),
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
  final List<Item> items = [];
  int nextId = 1;

  void _adicionar(String nome) {
    setState(() {
      items.add(Item(id: nextId++, nome: nome));
    });
  }

  void _editar(Item item, String novoNome) {
    setState(() {
      item.nome = novoNome;
    });
  }

  void _remover(int id) {
    setState(() {
      items.removeWhere((i) => i.id == id);
    });
  }

  Future<void> _mostrarDialogoCriar([Item? itemParaEditar]) async {
    final controller = TextEditingController(text: itemParaEditar?.nome ?? '');
    final isEdit = itemParaEditar != null;
    final result = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(isEdit ? 'Editar item' : 'Criar item'),
        content: TextField(controller: controller, decoration: const InputDecoration(labelText: 'Nome')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
          ElevatedButton(onPressed: () {
            final text = controller.text.trim();
            if (text.isNotEmpty) Navigator.pop(context, true);
          }, child: const Text('Salvar')),
        ],
      ),
    );
    if (result == true) {
      final text = controller.text.trim();
      if (isEdit) _editar(itemParaEditar!, text);
      else _adicionar(text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CRUD Flutter (simples)')),
      body: items.isEmpty
          ? const Center(child: Text('Nenhum item.'))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, i) {
                final it = items[i];
                return ListTile(
                  title: Text(it.nome),
                  leading: CircleAvatar(child: Text('${it.id}')),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(icon: const Icon(Icons.edit), onPressed: () => _mostrarDialogoCriar(it)),
                    IconButton(icon: const Icon(Icons.delete), onPressed: () => _remover(it.id)),
                  ]),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _mostrarDialogoCriar(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
