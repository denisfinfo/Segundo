void main() {

List<Map<String, dynamic>> alunos = [
  {"id": 98523488, "nome": "João da Silva", "telefone": null},
  {"id": 98523489, "nome": "Lucas Evangelista", "telefone": '11996541236'},
  {"id": 98523490, "nome": "Maria Teodoro", "telefone": '11944551236'},
  {"id": 98523491, "nome": "Isabel Santos", "telefone": null},
];

// 2.	Converta sua lista de map e uma lista de objetos//
List<Aluno> listaAlunosObjetos = alunos.map((map) => Aluno.fromMap(map)).toList();
//alunos.map(...): Passa por cada Map individual da lista original.//
//(map) => Aluno.fromMap(map): Envia o mapa atual para a função criada na classe.//

//3.	Imprima na tela o nome de cada aluno, requisito imprimir usando um atributo da classe.//
for (var aluno in listaAlunosObjetos) { // Loop para ler os dados da nova lista (dentro da void main)//
  
   // Acessando o atributo 'nome' diretamente do objeto//
    print(aluno.nome);
  
  
  }
}
//1.	Crie uma classe que represente a entidade do Map//
class Aluno {
  final int id;
  final String nome;
  final String? telefone; // interrogação indica que o valor pode ser nulo//
  // (é obrigatório porque a lista da API possui valores nulos (null) neste campo)//

//Construtor de classe//
  Aluno({
    required this.id,
    required this.nome,
    required this.telefone,
  });

  // Construtor do tipo factory para transformar o Map em um objeto Aluno//
  //Construtor Factory (fromMap): É o padrão mais utilizado no desenvolvimento Dart/Flutter.//
  //Ele recebe o Map<String, dynamic>, busca os valores através das chaves correspondentes ('id', 'nome', 'telefone')//
  //e retorna uma nova instância da classe Aluno.//
  factory Aluno.fromMap(Map<String, dynamic> map) {
    return Aluno(
      id: map['id'] as int,
      nome: map['nome'] as String, 
      telefone: map['telefone'] as String?,);
  }  
}