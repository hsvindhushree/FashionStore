package com.fashionstore.scratch;

import com.fashionstore.util.DBConnection;
import java.sql.*;

public class FinalFixProducts {
    public static void main(String[] args) {
        try (Connection conn = DBConnection.getConnection()) {
            // 1. Fix Running Shoes (PUMA)
            int shoeId = getProductId(conn, "Running Shoes");
            if (shoeId != -1) {
                clearVariants(conn, shoeId);
                addVariant(conn, shoeId, "6", 50);
                addVariant(conn, shoeId, "7", 50);
                addVariant(conn, shoeId, "8", 50);
                addVariant(conn, shoeId, "9", 50);
                addVariant(conn, shoeId, "10", 50);
                addVariant(conn, shoeId, "11", 50);
                System.out.println("Running Shoes variants fixed.");
            }

            // 2. Fix Leather Belt (WILDCRAFT)
            int beltId = getProductId(conn, "Leather Belt");
            if (beltId != -1) {
                clearVariants(conn, beltId);
                addVariant(conn, beltId, "S", 50);
                addVariant(conn, beltId, "M", 50);
                addVariant(conn, beltId, "L", 50);
                addVariant(conn, beltId, "XL", 50);
                System.out.println("Leather Belt variants fixed.");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private static int getProductId(Connection conn, String name) throws SQLException {
        PreparedStatement ps = conn.prepareStatement("SELECT product_id FROM products WHERE product_name LIKE ?");
        ps.setString(1, "%" + name + "%");
        ResultSet rs = ps.executeQuery();
        if (rs.next()) return rs.getInt(1);
        return -1;
    }


    private static void clearVariants(Connection conn, int pid) throws SQLException {
        PreparedStatement ps = conn.prepareStatement("DELETE FROM product_variants WHERE product_id = ?");
        ps.setInt(1, pid);
        ps.executeUpdate();
    }

    private static void addVariant(Connection conn, int pid, String size, int qty) throws SQLException {
        PreparedStatement ps = conn.prepareStatement("INSERT INTO product_variants (product_id, size, stock_quantity) VALUES (?, ?, ?)");
        ps.setInt(1, pid);
        ps.setString(2, size);
        ps.setInt(3, qty);
        ps.executeUpdate();
    }
}
