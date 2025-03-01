import java.io.FileInputStream;
import java.io.IOException;

public class Main {

    public static void main(String[] args) {
        if (args.length == 0) {
            System.exit(1);
        }

        String filePath = args[0];

        FileInputStream fileInputStream = null;
        try{
          fileInputStream = new FileInputStream(filePath);
          int byteRead;
          while ((byteRead = fileInputStream.read()) != -1) {
            System.out.print((char) byteRead);
          }
        } catch (IOException e) {
          e.printStackTrace();
        }
    }
}
