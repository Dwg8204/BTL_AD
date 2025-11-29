package com.phongkham.utils;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBContext {
    private static final String URL = "jdbc:mysql://localhost:3307/phongkhamdb";
    private static final String USER = "root"; 
    private static final String PASS = ""; 

    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(URL, USER, PASS);
        } catch (ClassNotFoundException e) {
            System.out.println("Lỗi: Không tìm thấy thư viện MySQL Driver!");
            System.out.println("Hãy kiểm tra lại file pom.xml đã có mysql-connector-java chưa.");
            e.printStackTrace();
        } catch (Exception e) {
            System.out.println("Lỗi: Không thể kết nối đến Database!");
            e.printStackTrace();
        }
        return null;
    }

    
    public static void main(String[] args) {
        System.out.println("Đang thử kết nối");
        Connection conn = getConnection();
        
        if (conn != null) {
            System.out.println("KẾT NỐI THÀNH CÔNG!");
        } else {
            System.out.println("KẾT NỐI THẤT BẠI!");
        }
    }
}