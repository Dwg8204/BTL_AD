package com.phongkham.dao;

import com.phongkham.utils.DBContext;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import java.sql.*;
import java.util.List;
import java.util.Map;

public class DonThuocDAO {

    public boolean luuDonThuoc(String maHoSo, String jsonThuoc, String loiDan) {
        Connection conn = null;
        PreparedStatement psDon = null;
        PreparedStatement psChiTiet = null;
        ResultSet rs = null;

        try {
            conn = DBContext.getConnection();
            conn.setAutoCommit(false); // Transaction

            // 1. TẠO HEADER ĐƠN THUỐC
            String sqlDon = "INSERT INTO DonThuoc(MaHoSo, NgayKe, LoiDan) VALUES (?, NOW(), ?)";
            psDon = conn.prepareStatement(sqlDon, Statement.RETURN_GENERATED_KEYS);
            psDon.setInt(1, Integer.parseInt(maHoSo));
            psDon.setString(2, loiDan); // Lưu lời dặn chung 
            
            int affectedRows = psDon.executeUpdate();
            if (affectedRows == 0) throw new SQLException("Lỗi tạo đơn thuốc.");

            // Lấy ID đơn thuốc vừa sinh ra
            int maDonThuoc = 0;
            rs = psDon.getGeneratedKeys();
            if (rs.next()) {
                maDonThuoc = rs.getInt(1); 
            } else {
                throw new SQLException("Không lấy được ID đơn thuốc.");
            }

            // 2. LƯU CHI TIẾT THUỐC
            Gson gson = new Gson();
            List<Map<String, String>> listThuoc = gson.fromJson(jsonThuoc, new TypeToken<List<Map<String, String>>>(){}.getType());
            
            String sqlChiTiet = "INSERT INTO ChiTietDonThuoc(MaDonThuoc, MaThuoc, SoLuong, CachDung) VALUES (?, ?, ?, ?)";
            psChiTiet = conn.prepareStatement(sqlChiTiet);

            for (Map<String, String> t : listThuoc) {
                psChiTiet.setInt(1, maDonThuoc);
                psChiTiet.setString(2, t.get("maThuoc"));
                psChiTiet.setInt(3, Integer.parseInt(t.get("soLuong")));
                
                // Lấy hướng dẫn cụ thể của từng thuốc từ JSON
                String cachDung = t.get("cachDung");
                psChiTiet.setString(4, (cachDung != null && !cachDung.isEmpty()) ? cachDung : "Theo chỉ định");
                
                psChiTiet.addBatch();
            }

            psChiTiet.executeBatch(); 

            conn.commit(); 
            return true;

        } catch (Exception e) {
            e.printStackTrace();
            try { if (conn != null) conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            return false;
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (psDon != null) psDon.close(); } catch (Exception e) {}
            try { if (psChiTiet != null) psChiTiet.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}