using System;
using System.Data.SqlClient;
using System.Diagnostics;

public class DataService
{
    private const string Password = "admin123";  // INVALID: hardcoded
    
    public void GetUser(string id)
    {
        // INVALID: SQL injection
        var query = $"SELECT * FROM Users WHERE Id = '{id}'";
        var cmd = new SqlCommand(query, conn);
        cmd.ExecuteReader();
    }
    
    public void RunCommand(string cmd)
    {
        // INVALID: command injection
        Process.Start("cmd.exe", "/c " + cmd);
    }
    
    public void ReadFile(string path)
    {
        // INVALID: path traversal
        var content = File.ReadAllText(path);
        Console.WriteLine(content);
    }
    
    public void LogError(Exception ex)
    {
        // INVALID: exposing stack trace
        Console.WriteLine(ex.ToString());
    }
}
