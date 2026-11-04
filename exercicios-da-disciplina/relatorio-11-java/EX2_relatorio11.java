import java.util.ArrayList;

// classe principal que executa o programa (padrao OneCompiler)
public class Main {
    public static void main(String[] args) {
        // criando dois itens comuns do cardapio com precos regulares
        ItemDoCardapio cafe = new ItemDoCardapio("Cafe Coado Leblanc", 10.0);
        ItemDoCardapio curry = new ItemDoCardapio("Curry da Casa", 25.0);

        // criando um combo com desconto (subclasse de ItemDoCardapio)
        ComboLeblanc combo = new ComboLeblanc("Combo Leblanc (Curry + Cafe)", 30.0);

        // criando o cafe e adicionando os tres itens ao cardapio
        CafeLeblanc leblanc = new CafeLeblanc();
        leblanc.adicionar(cafe);
        leblanc.adicionar(curry);
        leblanc.adicionar(combo);

        // exibindo o cardapio com os precos finais
        leblanc.mostrarCardapio();
    }
}

// classe base que representa um item do cardapio
class ItemDoCardapio {
    private String nome;
    private double preco;

    // construtor que recebe nome e preco
    public ItemDoCardapio(String nome, double preco) {
        this.nome = nome;
        this.preco = preco;
    }

    // getter para o nome
    public String getNome() {
        return this.nome;
    }

    // getter para o preco
    public double getPreco() {
        return this.preco;
    }

    // metodo que retorna o preco final (preco integral para itens comuns)
    public double precoFinal() {
        return this.preco;
    }
}

// classe ComboLeblanc que herda de ItemDoCardapio
class ComboLeblanc extends ItemDoCardapio {

    // construtor que repassa nome e preco para a classe pai
    public ComboLeblanc(String nome, double preco) {
        super(nome, preco);
    }

    // sobrescrita de precoFinal() aplicando 10% de desconto
    @Override
    public double precoFinal() {
        return getPreco() * 0.9;
    }
}

// classe que representa o Cafe Leblanc e gerencia os itens cadastrados
class CafeLeblanc {
    private ArrayList<ItemDoCardapio> cardapio;

    // construtor sem parametros que inicializa a lista vazia
    public CafeLeblanc() {
        this.cardapio = new ArrayList<ItemDoCardapio>();
    }

    // metodo que adiciona um item ja criado ao cardapio
    public void adicionar(ItemDoCardapio item) {
        this.cardapio.add(item);
    }

    // percorre o cardapio com um for-each e imprime o nome e precoFinal() de cada item
    public void mostrarCardapio() {
        System.out.println("=== CARDAPIO DO CAFE LEBLANC ===");
        for (ItemDoCardapio item : this.cardapio) {
            System.out.println(item.getNome() + " - R$ " + item.precoFinal());
        }
    }
}
