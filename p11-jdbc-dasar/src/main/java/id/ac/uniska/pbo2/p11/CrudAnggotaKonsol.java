
package id.ac.uniska.pbo2.p11;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class CrudAnggotaKonsol {

    public static void main(String[] args) throws SQLException {

        // Menampilkan seluruh anggota
        tampilkanSemua();

        // Menambahkan data anggota
        int id = tambah(
                "2410010334",
                "Daffa Surya Atmaja",
                "Teknik Informatika",
                "daffa@example.com"
        );

        System.out.println("\nAnggota berhasil ditambahkan dengan ID: " + id);

        // Mencari anggota berdasarkan nama
        cariNama("Daffa");

        // Mengubah email anggota
        ubahEmail("2410010334", "daffa.baru@example.com");

        // Menghapus anggota berdasarkan NPM
        hapusNpm("2410010334");

        // Menguji penghapusan anggota yang masih memiliki peminjaman
        System.out.println("\nMencoba menghapus anggota 2410010001:");

        try {
            hapusNpm("2410010001");
        } catch (SQLException e) {
            System.out.println("Penghapusan ditolak: " + e.getMessage());
        }

        // Menampilkan data anggota setelah proses CRUD
        tampilkanSemua();
    }

    // Menambahkan anggota baru
    public static int tambah(String npm, String nama,
                             String prodi, String email) throws SQLException {

        String sql = "INSERT INTO anggota (npm, nama, prodi, email) "
                   + "VALUES (?, ?, ?, ?)";

        try (Connection conn = KoneksiDatabase.buka();
             PreparedStatement ps = conn.prepareStatement(
                     sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, npm);
            ps.setString(2, nama);
            ps.setString(3, prodi);
            ps.setString(4, email);

            ps.executeUpdate();

            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }

        throw new SQLException("Gagal mendapatkan ID anggota.");
    }

    // Menampilkan seluruh anggota berdasarkan urutan NPM
    public static void tampilkanSemua() throws SQLException {

        String sql = "SELECT npm, nama, prodi FROM anggota ORDER BY npm";

        try (Connection conn = KoneksiDatabase.buka();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            System.out.println("\n=== DAFTAR ANGGOTA ===");

            while (rs.next()) {
                System.out.println(
                        rs.getString("npm") + " | "
                        + rs.getString("nama") + " | "
                        + rs.getString("prodi")
                );
            }
        }
    }

    // Mencari anggota berdasarkan sebagian nama
    public static void cariNama(String kata) throws SQLException {

        String sql = "SELECT npm, nama, prodi FROM anggota "
                   + "WHERE nama LIKE ? ORDER BY nama";

        try (Connection conn = KoneksiDatabase.buka();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + kata + "%");

            try (ResultSet rs = ps.executeQuery()) {

                System.out.println("\n=== HASIL PENCARIAN ===");

                while (rs.next()) {
                    System.out.println(
                            rs.getString("npm") + " | "
                            + rs.getString("nama") + " | "
                            + rs.getString("prodi")
                    );
                }
            }
        }
    }

    // Mengubah email anggota berdasarkan NPM
    public static void ubahEmail(String npm, String email)
            throws SQLException {

        String sql = "UPDATE anggota SET email = ? WHERE npm = ?";

        try (Connection conn = KoneksiDatabase.buka();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, npm);

            int baris = ps.executeUpdate();

            System.out.println(
                    "\nEmail berhasil diproses. Baris terpengaruh: " + baris
            );
        }
    }

    // Menghapus anggota berdasarkan NPM
    public static void hapusNpm(String npm) throws SQLException {

        String sql = "DELETE FROM anggota WHERE npm = ?";

        try (Connection conn = KoneksiDatabase.buka();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, npm);

            int baris = ps.executeUpdate();

            System.out.println(
                    "Penghapusan diproses. Baris terpengaruh: " + baris
            );
        }
    }
}
