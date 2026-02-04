import java.sql.*;
import java.io.*;

public class UserService {
    private static final String PASSWORD = "admin123";  // INVALID: hardcoded
    
    public User getUser(String id) throws SQLException {
        // INVALID: SQL injection
        String query = "SELECT * FROM users WHERE id = '" + id + "'";
        Statement stmt = conn.createStatement();
        return stmt.executeQuery(query);
    }
    
    public void processFile(String path) throws IOException {
        // INVALID: path traversal
        File file = new File(path);
        FileInputStream fis = new FileInputStream(file);  // INVALID: no validation
    }
    
    public void execute(String cmd) throws IOException {
        // INVALID: command injection
        Runtime.getRuntime().exec(cmd);
    }
    
    public Object deserialize(byte[] data) {
        // INVALID: insecure deserialization
        ObjectInputStream ois = new ObjectInputStream(new ByteArrayInputStream(data));
        return ois.readObject();  // INVALID: unchecked exception
    }
    
    public String hashPassword(String pass) {
        // INVALID: weak hash
        return DigestUtils.md5Hex(pass);
    }
}
