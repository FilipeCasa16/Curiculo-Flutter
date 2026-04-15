import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: CurriculoPage(),
    debugShowCheckedModeBanner: false,
  ));
}

// TELA PRINCIPAL
class CurriculoPage extends StatefulWidget {
  @override
  State<CurriculoPage> createState() => _CurriculoPageState();
}

class _CurriculoPageState extends State<CurriculoPage> {
  String nome = "Filipe";
  String resumo =
      "Meu nome é Filipe, tenho 17 anos, faço projeto nos Bombeiros e sou estudante de Técnico em Informática.";

  String escolaridade = "";
  String projetos = "";
  String recomendacoes = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Meu Currículo"),
        centerTitle: true,
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EditarPage(
                    nome,
                    resumo,
                    escolaridade,
                    projetos,
                    recomendacoes,
                  ),
                ),
              ).then((dados) {
                if (dados != null) {
                  setState(() {
                    nome = dados[0];
                    resumo = dados[1];
                    escolaridade = dados[2];
                    projetos = dados[3];
                    recomendacoes = dados[4];
                  });
                }
              });
            },
          )
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          Center(
            child: CircleAvatar(
              radius: 75,
              backgroundImage: AssetImage('imagens/Golfe.jpg'),
            ),
          ),
          SizedBox(height: 20),

          Center(
            child: Text(
              nome,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
          ),

          SizedBox(height: 10),

          Center(
            child: Text(
              resumo,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
            ),
          ),

          SizedBox(height: 20),
          Divider(thickness: 2),
          SizedBox(height: 10),

          // ESCOLARIDADE
          GestureDetector(
            onTap: () async {
              var resultado = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      DetalhePage("Escolaridade", escolaridade),
                ),
              );

              if (resultado != null) {
                setState(() {
                  escolaridade = resultado;
                });
              }
            },
            child: Card(
              child: ListTile(
                leading: Icon(Icons.school),
                title: Text("Escolaridade"),
              ),
            ),
          ),

          // PROJETOS
          GestureDetector(
            onTap: () async {
              var resultado = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      DetalhePage("Projetos", projetos),
                ),
              );

              if (resultado != null) {
                setState(() {
                  projetos = resultado;
                });
              }
            },
            child: Card(
              child: ListTile(
                leading: Icon(Icons.work),
                title: Text("Projetos"),
              ),
            ),
          ),

          // RECOMENDAÇÕES
          GestureDetector(
            onTap: () async {
              var resultado = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      DetalhePage("Recomendações", recomendacoes),
                ),
              );

              if (resultado != null) {
                setState(() {
                  recomendacoes = resultado;
                });
              }
            },
            child: Card(
              child: ListTile(
                leading: Icon(Icons.star),
                title: Text("Recomendações"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// TELA DE DETALHES 
class DetalhePage extends StatefulWidget {
  final String titulo;
  final String conteudo;

  DetalhePage(this.titulo, this.conteudo);

  @override
  State<DetalhePage> createState() => _DetalhePageState();
}

class _DetalhePageState extends State<DetalhePage> {
  late List<String> lista;

  @override
  void initState() {
    super.initState();

    lista = widget.conteudo.isEmpty
        ? []
        : widget.conteudo.split("\n• ").where((e) => e.isNotEmpty).toList();

    if (lista.isNotEmpty && lista[0].startsWith("• ")) {
      lista[0] = lista[0].replaceFirst("• ", "");
    }
  }


  void removerItem(int index) {
    setState(() {
      lista.removeAt(index);
      return 
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.titulo),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: lista.isEmpty
            ? Center(
                child: Text(
                  "Nenhum item cadastrado",
                  style: TextStyle(fontSize: 18),
                ),
              )
            : ListView.builder(
                itemCount: lista.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(lista[index]),
                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () => removerItem(index),
                    ),
                  );
                },
              ),
      ),
    );
  }
}


class EditarPage extends StatelessWidget {
  final TextEditingController nomeController;
  final TextEditingController resumoController;
  final TextEditingController escolaridadeController;
  final TextEditingController projetosController;
  final TextEditingController recomendacoesController;

  final String escolaridadeAtual;
  final String projetosAtual;
  final String recomendacoesAtual;

  EditarPage(String nome, String resumo, String escolaridade, String projetos,
      String recomendacoes)
      : nomeController = TextEditingController(text: nome),
        resumoController = TextEditingController(text: resumo),
        escolaridadeController = TextEditingController(),
        projetosController = TextEditingController(),
        recomendacoesController = TextEditingController(),
        escolaridadeAtual = escolaridade,
        projetosAtual = projetos,
        recomendacoesAtual = recomendacoes;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Editar Informações"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: ListView(
          children: [
            TextField(
              controller: nomeController,
              decoration: InputDecoration(
                labelText: "Nome",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: resumoController,
              decoration: InputDecoration(
                labelText: "Resumo",
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            SizedBox(height: 20),
            TextField(
              controller: escolaridadeController,
              decoration: InputDecoration(
                labelText: "Adicionar Escolaridade",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: projetosController,
              decoration: InputDecoration(
                labelText: "Adicionar Projeto",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: recomendacoesController,
              decoration: InputDecoration(
                labelText: "Adicionar Recomendação",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, [
                  nomeController.text,
                  resumoController.text,
                  escolaridadeAtual +
                      (escolaridadeController.text.isNotEmpty
                          ? "\n• ${escolaridadeController.text}"
                          : ""),
                  projetosAtual +
                      (projetosController.text.isNotEmpty
                          ? "\n• ${projetosController.text}"
                          : ""),
                  recomendacoesAtual +
                      (recomendacoesController.text.isNotEmpty
                          ? "\n• ${recomendacoesController.text}"
                          : ""),
                ]);
              },
              child: Text("Salvar"),
            ),
          ],
        ),
      ),
    );
  }
}