import java.sql.*;

public class TestDB {
    public static void main(String[] args) {
        String url = "jdbc:mysql://localhost:3306/fashion_store?useSSL=false&serverTimezone=UTC";
        String user = "root";
        String pass = "root";
        
        try (Connection conn = DriverManager.getConnection(url, user, pass)) {
            System.out.println("Connected to database.");
            DatabaseMetaData dbm = conn.getMetaData();
            ResultSet tables = dbm.getTables(null, null, "coupons", null);
            if (tables.next()) {
                System.out.println("Table 'coupons' exists.");
                ResultSet rs = conn.createStatement().executeQuery("SELECT * FROM coupons");
                System.out.println("Query executed successfully.");
                while (rs.next()) {
                    System.out.println("Coupon: " + rs.getString("code"));
                }
            } else {
                System.out.println("Table 'coupons' does NOT exist.");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
