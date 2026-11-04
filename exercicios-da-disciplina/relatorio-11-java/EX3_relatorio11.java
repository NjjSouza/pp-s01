import java.util.HashMap;

// classe principal que executa o programa (padrao OneCompiler)
public class Main {
    public static void main(String[] args) {
        // criando um Alienigena e um EspiritoYoukai
        Alienigena alien = new Alienigena("Serpente de Serpo");
        EspiritoYoukai espirito = new EspiritoYoukai("Turbo Vovo");

        // criando o mapa de avistamentos
        MapaDeAvistamentos mapa = new MapaDeAvistamentos();

        // registrando cada ser em um local a escolha
        mapa.registrar("Hospital Abandonado", alien);
        mapa.registrar("Tunel Subterraneo", espirito);

        // investigando os dois locais registrados
        System.out.println("--- Investigando locais registrados ---");
        mapa.investigar("Hospital Abandonado");
        mapa.investigar("Tunel Subterraneo");

        // investigando um terceiro local que nao foi registrado
        System.out.println("\n--- Investigando local nao registrado ---");
        mapa.investigar("Escola Municipal");
    }
}

// interface que define o contrato para seres sobrenaturais
interface Sobrenatural {
    void manifestar();
}

// classe Alienigena que implementa a interface Sobrenatural
class Alienigena implements Sobrenatural {
    private String nome;

    // construtor que recebe o nome
    public Alienigena(String nome) {
        this.nome = nome;
    }

    // implementacao do metodo manifestar() com comportamento de alienigena
    @Override
    public void manifestar() {
        System.out.println("O alienigena " + this.nome + " surge em uma nave espacial emitindo luzes misteriosas!");
    }
}

// classe EspiritoYoukai que implementa a interface Sobrenatural
class EspiritoYoukai implements Sobrenatural {
    private String nome;

    // construtor que recebe o nome
    public EspiritoYoukai(String nome) {
        this.nome = nome;
    }

    // implementacao do metodo manifestar() com comportamento de espirito
    @Override
    public void manifestar() {
        System.out.println("O espirito " + this.nome + " aparece flutuando em alta velocidade e solta uma gargalhada sinistra!");
    }
}

// classe que mapeia locais da cidade aos seres sobrenaturais
class MapaDeAvistamentos {
    // HashMap onde a chave e o nome do local e o valor e o ser sobrenatural
    private HashMap<String, Sobrenatural> avistamentos;

    // construtor sem parametros que inicializa o HashMap vazio
    public MapaDeAvistamentos() {
        this.avistamentos = new HashMap<String, Sobrenatural>();
    }

    // metodo para registrar o ser no mapa usando o local como chave
    public void registrar(String local, Sobrenatural ser) {
        this.avistamentos.put(local, ser);
    }

    // metodo que investiga o local: se null, esta tranquilo; senao, chama manifestar()
    public void investigar(String local) {
        Sobrenatural ser = this.avistamentos.get(local);
        if (ser == null) {
            System.out.println("Investigando '" + local + "': O local esta tranquilo, nenhuma atividade sobrenatural.");
        } else {
            System.out.print("Investigando '" + local + "': ");
            ser.manifestar();
        }
    }
}
