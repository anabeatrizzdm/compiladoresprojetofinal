import java.io.*;

class Main {
    public static void main(String[] args) throws Exception {
        FileReader in = new FileReader("entrada.txt");
        ListaErros listaErros = new ListaErros();
        scanner.Scanner scanner = new scanner.Scanner(in, listaErros);
        parser parser = new parser(scanner);
        parser.parse();
        if (!listaErros.hasErrors()) {
            System.out.println("Arquivo sem erros de sintaxe!");
        } else {
            System.out.println("Erros encontrados:");
            listaErros.dump();
        }
    }
}
