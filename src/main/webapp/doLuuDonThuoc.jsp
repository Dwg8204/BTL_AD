<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.phongkham.dao.DonThuocDAO" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Xử lý Lưu Đơn Thuốc</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        body {
            background-color: #f0f2f5;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .message-card {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            text-align: center;
            width: 450px;
            animation: zoomIn 0.3s ease-out;
        }
        .icon-box { font-size: 60px; margin-bottom: 20px; }
        .btn-ok {
            width: 100%; padding: 12px; font-size: 1.1rem;
            font-weight: 600; border-radius: 50px; margin-top: 25px;
            text-transform: uppercase;
        }
        @keyframes zoomIn {
            0% { transform: scale(0.5); opacity: 0; }
            100% { transform: scale(1); opacity: 1; }
        }
    </style>
</head>
<body>

    <%
        request.setCharacterEncoding("UTF-8");
        
        // 1. Nhận tham số
        String maHoSo = request.getParameter("maHoSo");
        String jsonThuoc = request.getParameter("jsonThuoc");
        
        // --- SỬA LỖI Ở ĐÂY: Phải lấy tham số loiDan từ form gửi sang ---
        // (Ở giao diện gdKeDonThuoc.jsp ta đã để hidden input name="loiDan" value="Theo đơn chi tiết")
        String loiDan = request.getParameter("loiDan"); 
        if(loiDan == null) loiDan = "Theo đơn thuốc chi tiết"; // Giá trị mặc định nếu null
        
        // 2. Gọi DAO
        DonThuocDAO dao = new DonThuocDAO();
        boolean isSuccess = dao.luuDonThuoc(maHoSo, jsonThuoc, loiDan);
    %>

    <div class="message-card">
        <% if(isSuccess) { %>
            <div class="icon-box text-success"><i class="fa-solid fa-file-circle-check"></i></div>
            <h3 class="text-success fw-bold mb-2">Lưu Đơn thuốc thành công!</h3>
            <p class="text-muted">Đơn thuốc đã được tạo và lưu vào hệ thống.</p>
            <a href="gdChiTietHoSo.jsp?maHoSo=<%= maHoSo %>" class="btn btn-success btn-ok shadow">OK</a>
        <% } else { %>
            <div class="icon-box text-danger"><i class="fa-solid fa-file-circle-xmark"></i></div>
            <h3 class="text-danger fw-bold mb-2">Lưu thất bại!</h3>
            <p class="text-muted">Có lỗi xảy ra khi lưu đơn thuốc.<br/>Vui lòng thử lại.</p>
            <button onclick="history.back()" class="btn btn-outline-danger btn-ok"><i class="fa-solid fa-rotate-left me-2"></i> Quay lại</button>
        <% } %>
    </div>

</body>
</html>