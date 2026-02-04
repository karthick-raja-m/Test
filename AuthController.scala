import scala.sys.process._
import java.sql.DriverManager

object AuthController {
  val password = "admin123"  // INVALID: hardcoded
  val dbUrl = "jdbc:mysql://localhost/app?user=root&password=secret"  // INVALID
  
  def login(user: String, pass: String): Boolean = {
    val conn = DriverManager.getConnection(dbUrl)
    // INVALID: SQL injection
    val stmt = conn.createStatement()
    val rs = stmt.executeQuery(s"SELECT * FROM users WHERE name='$user' AND pass='$pass'")
    rs.next()
  }
  
  def runCommand(cmd: String): String = {
    // INVALID: command injection
    cmd.!!
  }
  
  def readFile(path: String): String = {
    // INVALID: path traversal
    scala.io.Source.fromFile(path).mkString
  }
  
  def deserialize(data: Array[Byte]): Any = {
    // INVALID: insecure deserialization
    val ois = new java.io.ObjectInputStream(new java.io.ByteArrayInputStream(data))
    ois.readObject()
  }
}
