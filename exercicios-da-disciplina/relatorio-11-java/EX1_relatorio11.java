// classe principal que executa o programa (padrao OneCompiler)
public class Main {
    public static void main(String[] args) {
        // criando um Mago e um DemonioDoFogo e guardando em variaveis do tipo Morador (polimorfismo)
        Morador m1 = new Mago("Howl", "Transformacao");
        Morador m2 = new DemonioDoFogo("Calcifer");

        // chamando apresentar() nos dois moradores
        m1.apresentar();
        m2.apresentar();

        // tentativa de instanciar diretamente a classe abstrata Morador:
        // Morador m3 = new Morador("Generico");
        // -> Erro no OneCompiler: Morador is abstract; cannot be instantiated
        // Comentario: Classes abstratas nao podem ser instanciadas diretamente com o operador 'new'.
        // Elas servem como molde base conceitual para que classes filhas herdem seus membros
        // e implementem obrigatoriamente seus metodos abstratos.
    }
}

// classe abstrata que serve de base para qualquer morador do castelo
abstract class Morador {
    private String nome;

    // construtor que recebe o nome
    public Morador(String nome) {
        this.nome = nome;
    }

    // getter para o atributo privado nome
    public String getNome() {
        return this.nome;
    }

    // metodo abstrato que obriga as subclasses a implementarem sua apresentacao
    public abstract void apresentar();
}

// classe Mago que herda de Morador
class Mago extends Morador {
    private String feitico;

    // construtor que repassa o nome com super(nome) e inicializa o feitico
    public Mago(String nome, String feitico) {
        super(nome);
        this.feitico = feitico;
    }

    // sobrescrita de apresentar() usando getNome() e o feitico
    @Override
    public void apresentar() {
        System.out.println("Eu sou o mago " + getNome() + " e uso o feitico de " + this.feitico + "!");
    }
}

// classe DemonioDoFogo que herda de Morador
class DemonioDoFogo extends Morador {

    // construtor que repassa o nome com super(nome)
    public DemonioDoFogo(String nome) {
        super(nome);
    }

    // sobrescrita de apresentar() informando o nome e que faz o castelo andar
    @Override
    public void apresentar() {
        System.out.println("Eu sou " + getNome() + ", o demonio do fogo, e eu faco este castelo andar!");
    }
}
