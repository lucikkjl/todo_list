import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Tarefa {
  String titulo;
  bool concluida;

  Tarefa({required this.titulo, this.concluida = false});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lista de tarefas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 133, 94, 49),
        ),
        useMaterial3: true,
      ),
      home: const TodoListPage(),
    );
  }
}

class TodoListPage extends StatefulWidget {
  const TodoListPage({super.key});

  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  final List<Tarefa> _tarefas = [];
  final TextEditingController _controller = TextEditingController();

  int get _tarefasConcluidas => _tarefas.where((t) => t.concluida).length;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _adicionarTarefa() {
    if (_controller.text.trim().isNotEmpty) {
      setState(() {
        _tarefas.add(Tarefa(titulo: _controller.text.trim()));
        _controller.clear();
      });
    }
  }

  void _alternarConclusao(int index, bool? valor) {
    setState(() {
      _tarefas[index].concluida = valor ?? false;
    });
  }

  void _removerTarefa(int index) {
    setState(() {
      _tarefas.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 133, 94, 49),
        title: const Text(
          'Minha Lista de Tarefas',
          style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(20.0),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              'Concluídas: $_tarefasConcluidas / ${_tarefas.length}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 255, 255, 255),
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Digite o nome da tarefa...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _adicionarTarefa(),
                  ),
                ),
                const SizedBox(width: 8),
                FloatingActionButton(
                  onPressed: _adicionarTarefa,
                  mini: true,
                  backgroundColor: const Color.fromARGB( 255, 133, 94, 49 ),
                  foregroundColor: Colors.white,
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),

          Expanded(
            child: _tarefas.isEmpty
                ? const Center(
                    child: Text('Sua lista está vazia! Adicione uma tarefa.'),
                  )
                : ListView.builder(
                    itemCount: _tarefas.length,
                    itemBuilder: (context, index) {
                      final tarefa = _tarefas[index];
                      return ListTile(
                        leading: Checkbox(
                          value: tarefa.concluida,
                          onChanged: (valor) =>
                              _alternarConclusao(index, valor),
                        ),
                        title: Text(
                          tarefa.titulo,
                          style: TextStyle(
                            decoration: tarefa.concluida
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Color.fromARGB(255, 0, 0, 0),
                          ),
                          onPressed: () => _removerTarefa(index),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
