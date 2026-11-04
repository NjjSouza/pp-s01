import java.util.ArrayList;

// classe principal que executa o programa (padrao OneCompiler)
public class Main {
    public static void main(String[] args) {
        // criando os monstros antes do cozinheiro (existem de forma independente)
        Slime slime = new Slime("Slime Verde");
        Mandragora mandragora = new Mandragora("Mandragora Gritadeira");

        // criando o cozinheiro com nome e material da panela (a Panela nasce dentro dele)
        Cozinheiro senshi = new Cozinheiro("Senshi", "Ferro Fundido");

        // adicionando os monstros como ingredientes do banquete (agregacao)
        senshi.adicionarIngrediente(slime);
        senshi.adicionarIngrediente(mandragora);

        // servindo o banquete com o cozinheiro, panela e receitas
        senshi.servirBanquete();
    }
}

// classe abstrata que representa um monstro da masmorra
abstract class Monstro {
    private String nome;

    // construtor que inicializa o nome do monstro
    public Monstro(String nome) {
        this.nome = nome;
    }

    // getter para o atributo nome
    public String getNome() {
        return this.nome;
    }

    // metodo abstrato que retorna o modo de preparo culinario
    public abstract String receita();
}

// classe Slime que herda de Monstro
class Slime extends Monstro {

    // construtor que repassa o nome com super(nome)
    public Slime(String nome) {
        super(nome);
    }

    // sobrescrita de receita() com o modo de preparo de Slime
    @Override
    public String receita() {
        return "Desidratar com sal marinho, ferver ate virar gelatina transparente e servir como sobremesa gelada.";
    }
}

// classe Mandragora que herda de Monstro
class Mandragora extends Monstro {

    // construtor que repassa o nome com super(nome)
    public Mandragora(String nome) {
        super(nome);
    }

    // sobrescrita de receita() com o modo de preparo de Mandragora
    @Override
    public String receita() {
        return "Retirar as folhas amargas com cuidado, cozinhar a raiz no vapor e refogar com ervas da floresta.";
    }
}

// parte composta: classe Panela
class Panela {
    private String material;

    // construtor que inicializa o material
    public Panela(String material) {
        this.material = material;
    }

    // getter para o material
    public String getMaterial() {
        return this.material;
    }
}

// classe Cozinheiro que demonstra composicao (Panela) e agregacao (Monstro)
class Cozinheiro {
    private String nome;
    private Panela panela; // composicao: objeto dependente
    private ArrayList<Monstro> ingredientes; // agregacao: colecao de objetos independentes

    // construtor que cria a Panela internamente e instancia a lista vazia
    public Cozinheiro(String nome, String materialDaPanela) {
        this.nome = nome;
        this.panela = new Panela(materialDaPanela); // composicao: a Panela e criada aqui dentro
        this.ingredientes = new ArrayList<Monstro>(); // lista de ingredientes vazia
    }

    // metodo que adiciona um monstro ja instanciado a lista (agregacao)
    public void adicionarIngrediente(Monstro monstro) {
        this.ingredientes.add(monstro);
    }

    // metodo que imprime o cozinheiro, material da panela e a receita de cada ingrediente
    public void servirBanquete() {
        System.out.println("Cozinheiro: " + this.nome + " | Panela de: " + this.panela.getMaterial());
        System.out.println("=== Banquete da Masmorra ===");
        for (Monstro ingrediente : this.ingredientes) {
            System.out.println("- " + ingrediente.getNome() + ": " + ingrediente.receita());
        }
    }
}

// ==============================================================================
// Explicacao sobre Composicao e Agregacao neste programa:
//
// 1. Composicao (relacao forte 'parte-todo'):
//    A relacao entre Cozinheiro e Panela e de composicao. A instancia de Panela e
//    criada diretamente dentro do construtor de Cozinheiro (new Panela(...)),
//    nascendo com ele. O ciclo de vida da Panela esta totalmente acoplado ao do
//    Cozinheiro: se o objeto Cozinheiro deixar de existir, a sua Panela tambem sera
//    destruida.
//
// 2. Agregacao (relacao fraca 'tem-um' / associacao por colecao):
//    A relacao entre Cozinheiro e os monstros na lista de ingredientes e de agregacao.
//    Os objetos Slime e Mandragora foram instanciados previamente no metodo main,
//    fora do Cozinheiro, e sao apenas recebidos e armazenados pelo metodo
//    adicionarIngrediente(...). Caso o Cozinheiro deixe de existir, os objetos Monstro
//    continuam existindo normalmente de forma independente.
// ==============================================================================
