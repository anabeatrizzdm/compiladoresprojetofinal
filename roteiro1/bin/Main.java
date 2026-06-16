import java.io.*;

public class Main {
    public static void main(String[] args) throws Exception {
        InputStream input;
        if (args.length > 0) {
            input = new FileInputStream(args[0]);
        } else {
            input = System.in;
        }
        Scanner scanner = new Scanner(input);
        parser p = new parser(scanner);
        p.parse();
    }
}
