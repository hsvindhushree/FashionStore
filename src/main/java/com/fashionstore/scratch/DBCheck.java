package com.fashionstore.scratch;

import com.fashionstore.util.DBConnection;
import java.sql.*;

public class DBCheck {
    public static void main(String[] args) {
        try (Connection conn = DBConnection.getConnection()) {
            System.out.println("Checking tables...");
            DatabaseMetaData meta = conn.getMetaData();
            
            String[] types = {"TABLE"};
            ResultSet rs = meta.getTables(null, null, "%", types);
            while (rs.next()) {
                System.out.println("Table: " + rs.getString("TABLE_NAME"));
            }
            
            System.out.println("\nChecking 'refunds' columns:");
            ResultSet columns = meta.getColumns(null, null, "refunds", "%");
            while (columns.next()) {
                System.out.println("  " + columns.getString("COLUMN_NAME") + " (" + columns.getString("TYPE_NAME") + ")");
            }
            
            System.out.println("\nChecking 'rewards' columns:");
            columns = meta.getColumns(null, null, "rewards", "%");
            while (columns.next()) {
                System.out.println("  " + columns.getString("COLUMN_NAME") + " (" + columns.getString("TYPE_NAME") + ")");
            }

            System.out.println("\nChecking 'reward_history' columns:");
            columns = meta.getColumns(null, null, "reward_history", "%");
            while (columns.next()) {
                System.out.println("  " + columns.getString("COLUMN_NAME") + " (" + columns.getString("TYPE_NAME") + ")");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
