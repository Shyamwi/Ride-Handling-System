package sendPackage;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

	private static String url = "jdbc:mysql://localhost:3306/package";
	
	//private static String url = "jdbc:mysql://localhost:3306/";
	private static String user = "root";
	private static String pass = "SMWish";
	private static Connection con;
	
	public static Connection getConnection() {
		
	try {
		
		Class.forName("com.mysql.jdbc.Driver");
		con = DriverManager.getConnection(url, user, pass);
		
	}
	catch(Exception e){
		
		System.out.println("Database not connected");
	}
	
	return con;
	
	}
}
