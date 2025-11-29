package com.phongkham.model;
public class HoSoBenhAn {
    private int maHoSo;
    private String trieuChung;
    private String ketQuaChanDoan;
    private BenhNhan benhNhan; 
    // Getters Setters
    public int getMaHoSo() { return maHoSo; }
    public void setMaHoSo(int maHoSo) { this.maHoSo = maHoSo; }
    public String getTrieuChung() { return trieuChung; }
    public void setTrieuChung(String trieuChung) { this.trieuChung = trieuChung; }
    public String getKetQuaChanDoan() { return ketQuaChanDoan; }
    public void setKetQuaChanDoan(String k) { this.ketQuaChanDoan = k; }
    public BenhNhan getBenhNhan() { return benhNhan; }
    public void setBenhNhan(BenhNhan benhNhan) { this.benhNhan = benhNhan; }
}