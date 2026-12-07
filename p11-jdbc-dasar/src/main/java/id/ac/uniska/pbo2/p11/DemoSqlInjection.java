
package id.ac.uniska.pbo2.p11;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class DemoSqlInjection {

    public static void main(String[] args) throws SQLException {

        String input = "admin' -- ";

        System.out.println("Input pengguna: " + input);

        String sqlAman = "SELECT id, username FROM pengguna "
                + "WHERE username = ? AND password_hash = ?";

        try (Connection conn = KoneksiDatabase.buka();
             PreparedStatement ps = conn.prepareStatement(sqlAman)) {

            ps.setString(1, input);
            ps.setString(2, "password123");

            try (ResultSet rs = ps.executeQuery()) {
                System.out.println("\nHasil PreparedStatement:");

                if (rs.next()) {
                    System.out.println("Login berhasil.");
                } else {
                    System.out.println("Login gagal. Input dianggap sebagai data biasa.");
                }
            }
        }

        System.out.println("\nPreparedStatement menjaga input pengguna "
                + "agar tidak dieksekusi sebagai bagian dari SQL.");
    }
}
