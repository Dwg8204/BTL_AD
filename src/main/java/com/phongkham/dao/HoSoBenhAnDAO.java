package com.phongkham.dao;
import com.phongkham.utils.DBContext;
import com.phongkham.model.*;
import java.sql.*;
import java.util.*;

public class HoSoBenhAnDAO {
    // Bước 4: Lấy danh sách hồ sơ
    public List<HoSoBenhAn> getDSHoSoChoKham(String maBacSi) {
        List<HoSoBenhAn> list = new ArrayList<>();
        String sql = "SELECT h.MaHoSo, h.TrieuChung, b.HoTen FROM HoSoBenhAn h JOIN BenhNhan b ON h.MaBenhNhan = b.MaBenhNhan WHERE h.MaBacSi = ?";
        try (Connection conn = DBContext.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, maBacSi);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                HoSoBenhAn hs = new HoSoBenhAn();
                hs.setMaHoSo(rs.getInt("MaHoSo"));
                hs.setTrieuChung(rs.getString("TrieuChung"));
                BenhNhan bn = new BenhNhan();
                bn.setHoTen(rs.getString("HoTen"));
                hs.setBenhNhan(bn);
                list.add(hs);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // Bước 13: Lấy chi tiết hồ sơ
    public HoSoBenhAn getChiTietHoSo(String maHoSo) {
        HoSoBenhAn hs = new HoSoBenhAn();
        String sql = "SELECT h.*, b.HoTen FROM HoSoBenhAn h JOIN BenhNhan b ON h.MaBenhNhan = b.MaBenhNhan WHERE h.MaHoSo = ?";
        try (Connection conn = DBContext.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, Integer.parseInt(maHoSo));
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                hs.setMaHoSo(rs.getInt("MaHoSo"));
                hs.setTrieuChung(rs.getString("TrieuChung"));
                hs.setKetQuaChanDoan(rs.getString("KetQuaChanDoan"));
                BenhNhan bn = new BenhNhan();
                bn.setHoTen(rs.getString("HoTen"));
                hs.setBenhNhan(bn);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return hs;
    }

    // Bước 45: Lưu chẩn đoán
    public boolean luuKetQuaChanDoan(String maHoSo, String ketQua) {
        String sql = "UPDATE HoSoBenhAn SET KetQuaChanDoan = ? WHERE MaHoSo = ?";
        try (Connection conn = DBContext.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, ketQua);
            ps.setInt(2, Integer.parseInt(maHoSo));
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }
}