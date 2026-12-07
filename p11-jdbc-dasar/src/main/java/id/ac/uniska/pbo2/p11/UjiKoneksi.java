package id.ac.uniska.pbo2.p11;

import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.SQLException;

public class UjiKoneksi {

    public static void main(String[] args) {
        try (Connection conn = KoneksiDatabase.buka()) {
            DatabaseMetaData info = conn.getMetaData();

            System.out.println("Terhubung ke "
                    + info.getDatabaseProductName() + " "
                    + info.getDatabaseProductVersion());

            System.out.println("Database aktif: "
                    + conn.getCatalog());

        } catch (SQLException e) {
            System.out.println("Koneksi gagal: " + e.getMessage());
        }
    }
}
