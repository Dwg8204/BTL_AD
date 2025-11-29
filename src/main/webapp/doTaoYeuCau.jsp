<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.phongkham.dao.YeuCauChuyenKhoaDAO" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thông báo hệ thống</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <style>
        body {
            background-color: #f0f2f5;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', sans-serif;
        }
        .message-card {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            text-align: center;
            width: 400px;
        }
        .icon-box {
            font-size: 60px;
            margin-bottom: 20px;
        }
        .btn-ok {
            width: 100%;
            padding: 10px;
            font-size: 1.1rem;
            font-weight: 600;
            border-radius: 50px;
            margin-top: 20px;
        }
    </style>
</head>
<body>

    <%
        request.setCharacterEncoding("UTF-8");
        
        String maHoSo = request.getParameter("maHoSo");
        String maDV = request.getParameter("maDichVu");
        String phong = request.getParameter("phongThucHien");
        
        YeuCauChuyenKhoaDAO dao = new YeuCauChuyenKhoaDAO();
        boolean isSuccess = dao.taoYeuCau(maHoSo, maDV, phong);
    %>

    <div class="message-card">
        <% if(isSuccess) { %>
            <div class="icon-box text-success">
                <i class="fa-solid fa-circle-check"></i>
            </div>
            <h3 class="text-success mb-3">Thành công!</h3>
            <p class="text-muted">Đã tạo yêu cầu chuyên khoa.</p>
            
            <a href="gdChiTietHoSo.jsp?maHoSo=<%= maHoSo %>" class="btn btn-success btn-ok">OK</a>

        <% } else { %>
            <div class="icon-box text-danger">
                <i class="fa-solid fa-circle-xmark"></i>
            </div>
            <h3 class="text-danger mb-3">Thất bại!</h3>
            <p class="text-muted">Có lỗi xảy ra khi lưu dữ liệu.</p>
            
            <button onclick="history.back()" class="btn btn-outline-danger btn-ok">Quay lại</button>
        <% } %>
    </div>

</body>
</html>