
/*
 * Nama: Daffa Surya Atmaja
 * NPM: 2410010334
 */

package id.ac.uniska.pbo2.uts;

import java.util.ArrayList;
import java.util.List;
import javax.swing.table.AbstractTableModel;

public class BarangTableModel extends AbstractTableModel {

    private final String[] kolom = {
        "Nama Barang", "Kategori", "Harga", "Jumlah", "Subtotal"
    };

    private final List<Barang> daftarBarang = new ArrayList<>();

    @Override
    public int getRowCount() {
        return daftarBarang.size();
    }

    @Override
    public int getColumnCount() {
        return kolom.length;
    }

    @Override
    public String getColumnName(int column) {
        return kolom[column];
    }

    @Override
    public Object getValueAt(int rowIndex, int columnIndex) {
        Barang barang = daftarBarang.get(rowIndex);

        switch (columnIndex) {
            case 0:
                return barang.getNama();
            case 1:
                return barang.getKategori();
            case 2:
                return barang.getHarga();
            case 3:
                return barang.getJumlah();
            case 4:
                return barang.getSubtotal();
            default:
                return null;
        }
    }

    public void tambahBarang(Barang barang) {
        daftarBarang.add(barang);
        fireTableRowsInserted(
            daftarBarang.size() - 1,
            daftarBarang.size() - 1
        );
    }

    public int getTotal() {
        int total = 0;

        for (Barang barang : daftarBarang) {
            total += barang.getSubtotal();
        }

        return total;
    }

    public int getDiskon() {
        if (getTotal() >= 100000) {
            return (int) (getTotal() * 0.10);
        }

        return 0;
    }

    public int getBayar() {
        return getTotal() - getDiskon();
    }
    
    public boolean namaSudahAda(String nama) {
    for (Barang barang : daftarBarang) {
        if (barang.getNama().equalsIgnoreCase(nama.trim())) {
            return true;
        }
    }

    return false;
}
}
