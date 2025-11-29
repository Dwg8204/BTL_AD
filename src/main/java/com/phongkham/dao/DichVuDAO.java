package com.phongkham.dao;
import com.phongkham.utils.DBContext;
import com.phongkham.model.DichVu;
import java.sql.*;
import java.util.*;

public class DichVuDAO {
    // Bước 22: Lấy danh sách dịch vụ
    public List<DichVu> getDSDichVu() {
        List<DichVu> list = new ArrayList<>();
        String sql = "SELECT * FROM DichVu";
        try (Connection conn = DBContext.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                DichVu dv = new DichVu();
                dv.setMaDichVu(rs.getString("MaDichVu"));
                dv.setTenDichVu(rs.getString("TenDichVu"));
                list.add(dv);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}