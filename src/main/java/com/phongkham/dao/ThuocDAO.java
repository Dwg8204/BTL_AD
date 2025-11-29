package com.phongkham.dao;
import com.phongkham.utils.DBContext;
import com.phongkham.model.Thuoc;
import java.sql.*;
import java.util.*;

public class ThuocDAO {
    // Bước 53: Tìm thuốc
    public List<Thuoc> timKiemThuoc(String tuKhoa) {
        List<Thuoc> list = new ArrayList<>();
        String sql = "SELECT * FROM Thuoc WHERE TenThuoc LIKE ?";
        try (Connection conn = DBContext.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + tuKhoa + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Thuoc t = new Thuoc();
                t.setMaThuoc(rs.getString("MaThuoc"));
                t.setTenThuoc(rs.getString("TenThuoc"));
                t.setSoLuongTon(rs.getInt("SoLuongTon"));
                t.setDonViTinh(rs.getString("DonViTinh"));
                list.add(t);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}