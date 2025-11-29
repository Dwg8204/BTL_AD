<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.phongkham.dao.HoSoBenhAnDAO" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trạng thái lưu chẩn đoán</title>
    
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
            width: 420px;
            animation: slideUp 0.4s ease-out;
        }
        .icon-box {
            font-size: 60px;
            margin-bottom: 20px;
        }
        .btn-ok {
            width: 100%;
            padding: 12px;
            font-size: 1.1rem;
            font-weight: 600;
            border-radius: 50px;
            margin-top: 25px;
            text-transform: uppercase;
        }
        
        @keyframes slideUp {
            from { transform: translateY(20px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }
    </style>
</head>
<body>

    <%
        // BẮT BUỘC: Đặt mã hóa UTF-8 để không lỗi font tiếng Việt khi nhập text
        request.setCharacterEncoding("UTF-8");
        
        String maHoSo = request.getParameter("maHoSo");
        String ketQua = request.getParameter("ketQua");
        
        HoSoBenhAnDAO dao = new HoSoBenhAnDAO();
        boolean isSuccess = dao.luuKetQuaChanDoan(maHoSo, ketQua);
    %>

    <div class="message-card">
        <% if(isSuccess) { %>
            <div class="icon-box text-success">
                <i class="fa-solid fa-clipboard-user"></i>
            </div>
            
            <h3 class="text-success fw-bold mb-2">Đã lưu chẩn đoán!</h3>
            <p class="text-muted">Thông tin chẩn đoán và hướng điều trị<br/>đã được cập nhật vào hồ sơ.</p>
            
            <a href="gdChiTietHoSo.jsp?maHoSo=<%= maHoSo %>" class="btn btn-success btn-ok shadow">
                OK
            </a>

        <% } else { %>
            <div class="icon-box text-danger">
                <i class="fa-solid fa-triangle-exclamation"></i>
            </div>
            
            <h3 class="text-danger fw-bold mb-2">Lưu thất bại!</h3>
            <p class="text-muted">Hệ thống gặp sự cố khi lưu dữ liệu.<br/>Vui lòng thử lại sau.</p>
            
            <button onclick="history.back()" class="btn btn-outline-danger btn-ok">
                <i class="fa-solid fa-rotate-left me-2"></i> Quay lại
            </button>
        <% } %>
    </div>

</body>
</html>