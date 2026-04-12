import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: CurriculoPage(),
    debugShowCheckedModeBanner: false,
  ));
}

//////////////////// TELA PRINCIPAL ////////////////////////
class CurriculoPage extends StatefulWidget {
  @override
  State<CurriculoPage> createState() => _CurriculoPageState();
}

class _CurriculoPageState extends State<CurriculoPage> {
  String nome = "Filipe";
  String resumo = "Meu nome é Filipe, tenho 17 anos, faço projeto nos Bombeiros e sou estudante de Técnico em Informática.";
  String escolaridade = "Estou fazendo o 3º ano do Ensino Médio no IFC.";
  String projetos = "Tenhos trabalhos de aula no GitHub, juntamente desse currículo, um campo minado em flutter e meu primeiro site em HTML.";
  String recomendacoes = "Participo do projeto Bombeiro Mirins e Aspirantesnos bombeiros voluntários, tendo uma pequena experiência em primeiros socorros.";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Meu Currículo"),
        centerTitle: true,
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
        backgroundColor: Colors.green,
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
              resumo.isEmpty ? "Adicione um resumo sobre você" : resumo,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
            ),
          ),

          SizedBox(height: 20),

          Divider(), 

          SizedBox(height: 10),

          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      DetalhePage("Escolaridade", escolaridade),
                ),
              );
            },
            child: Card(
              child: ListTile(
                leading: Icon(Icons.school),
                title: Text("Escolaridade"),
              ),
            ),
          ),

        
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetalhePage("Projetos", projetos),
                ),
              );
            },
            child: Card(
              child: ListTile(
                leading: Icon(Icons.work),
                title: Text("Projetos"),
              ),
            ),
          ),

  
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      DetalhePage("Recomendações", recomendacoes),
                ),
              );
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

//////////////////// TELA DE DETALHES ////////////////////////
class DetalhePage extends StatelessWidget {
  final String titulo;
  final String conteudo;

  DetalhePage(this.titulo, this.conteudo);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titulo),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: Text(
            conteudo.isEmpty ? "" : conteudo,
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}

//////////////////// TELA DE EDIÇÃO ////////////////////////
class EditarPage extends StatelessWidget {
  final TextEditingController nomeController;
  final TextEditingController resumoController;
  final TextEditingController escolaridadeController;
  final TextEditingController projetosController;
  final TextEditingController recomendacoesController;

  EditarPage(String nome, String resumo, String escolaridade, String projetos,
      String recomendacoes)
      : nomeController = TextEditingController(text: nome),
        resumoController = TextEditingController(text: resumo),
        escolaridadeController = TextEditingController(text: escolaridade),
        projetosController = TextEditingController(text: projetos),
        recomendacoesController = TextEditingController(text: recomendacoes);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Editar Informações"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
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
                labelText: "Resumo/Descrição",
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),

            SizedBox(height: 20),

         
            TextField(
              controller: escolaridadeController,
              decoration: InputDecoration(
                labelText: "Escolaridade",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

          
            TextField(
              controller: projetosController,
              decoration: InputDecoration(
                labelText: "Projetos",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

           
            TextField(
              controller: recomendacoesController,
              decoration: InputDecoration(
                labelText: "Recomendações",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, [
                  nomeController.text,
                  resumoController.text,
                  escolaridadeController.text,
                  projetosController.text,
                  recomendacoesController.text,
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