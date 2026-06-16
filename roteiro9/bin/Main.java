import java.io.*;
import erros.ListaErros;

public class Main {
    public static void main(String[] args) throws Exception {
        FileReader in = new FileReader("entrada.txt");
        ListaErros listaErros = new ListaErros();

        // redefinimos o construtor de Scanner para tambem recebe uma listaErros vazia
        scanner.Scanner scanner = new scanner.Scanner(in, listaErros);
        parser parser = new parser(scanner);

        parser.parse();
        if (!listaErros.hasErrors()) {
            System.out.println("Sintaxe Correta");
        } else {
            System.out.println("Erros encontrados:");
            listaErros.dump();
        }
    }
}
