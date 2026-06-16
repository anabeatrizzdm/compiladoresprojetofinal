import java.util.ArrayList;
import java.util.List;

public class ListaErro {
    private List<Erro> erros = new ArrayList<>();
    private static ListaErro instancia = new ListaErro();

    private ListaErro() {}

    public static ListaErro getInstance() { return instancia; }

    public void adicionar(String tipo, String mensagem, int linha, int coluna) {
        erros.add(new Erro(tipo, mensagem, linha, coluna));
    }

    public boolean temErros() { return !erros.isEmpty(); }

    public void imprimir() {
        if (erros.isEmpty()) {
            System.out.println("Nenhum erro encontrado.");
        } else {
            System.out.println("\n=== LISTA DE ERROS (" + erros.size() + ") ===");
            for (Erro e : erros) {
                System.out.println(e);
            }
        }
    }
}
