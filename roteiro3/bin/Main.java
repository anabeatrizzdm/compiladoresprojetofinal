import java.io.*;

public class Main {
    public static void main(String[] args) throws Exception {
        InputStream input = args.length > 0 ? new FileInputStream(args[0]) : System.in;
        Scanner scanner = new Scanner(input);
        parser p = new parser(scanner);
        p.parse();
    }
}
