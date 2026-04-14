package DB;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {

        Connection con = null;

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/sugarfactory?useSSL=false&allowPublicKeyRetrieval=true",
                    "root",
                    "root"
            );

            System.out.println("Database Connected Successfully");

        } catch (Exception e) {

            System.out.println("Database Connection Failed");
            e.printStackTrace();   // IMPORTANT

        }

        return con;
    }
}