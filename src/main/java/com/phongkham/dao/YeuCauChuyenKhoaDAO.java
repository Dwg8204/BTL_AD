package com.phongkham.dao;
import com.phongkham.utils.DBContext;
import com.phongkham.model.YeuCauChuyenKhoa;
import java.sql.*;
import java.util.*;

public class YeuCauChuyenKhoaDAO {
    // Bước 31: Tạo yêu cầu
    public boolean taoYeuCau(String maHoSo, String maDichVu, String phong) {
        String sql = "INSERT INTO YeuCauChuyenKhoa(MaHoSo, MaDichVu, PhongThucHien) VALUES (?, ?, ?)";
        try (Connection conn = DBContext.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, Integer.parseInt(maHoSo));
            ps.setString(2, maDichVu);
            ps.setString(3, phong);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }

    // Bước 37: Lấy kết quả CLS
    public List<YeuCauChuyenKhoa> getKetQuaCLS(String maHoSo) {
        List<YeuCauChuyenKhoa> list = new ArrayList<>();
        String sql = "SELECT * FROM YeuCauChuyenKhoa WHERE MaHoSo = ? AND KetQuaCLS IS NOT NULL";
        try (Connection conn = DBContext.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, Integer.parseInt(maHoSo));
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                YeuCauChuyenKhoa yc = new YeuCauChuyenKhoa();
                yc.setKetQuaCLS(rs.getString("KetQuaCLS"));
                list.add(yc);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}