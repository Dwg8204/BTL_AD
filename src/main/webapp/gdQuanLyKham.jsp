<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.phongkham.dao.HoSoBenhAnDAO" %>
<%@ page import="com.phongkham.model.HoSoBenhAn" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Khám bệnh | Phòng khám</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

    <style>
        body {
            background-color: #e3f2fd; 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            padding-top: 50px;
        }
        .main-container {
            max-width: 1000px;
            margin: 0 auto;
        }
        .card-list {
            border: none;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            overflow: hidden; 
        }
        .card-header {
            background-color: white;
            border-bottom: 2px solid #f0f0f0;
            padding: 20px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .table-custom thead {
            background-color: #f8f9fa;
            color: #6c757d;
        }
        .table-custom th {
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.85rem;
            padding: 15px;
        }
        .table-custom td {
            padding: 15px;
            vertical-align: middle;
        }
        .btn-exam {
            border-radius: 20px;
            padding: 5px 20px;
            font-weight: 500;
        }
        .badge-id {
            background-color: #e7f1ff;
            color: #0d6efd;
            padding: 5px 10px;
            border-radius: 5px;
            font-family: monospace;
            font-size: 0.9rem;
        }
        .status-empty {
            padding: 50px;
            text-align: center;
            color: #6c757d;
        }
    </style>
</head>
<body>

    <div class="container main-container">
        
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h2 class="fw-bold text-primary mb-0"><i class="fa-solid fa-list-check me-2"></i>Danh sách chờ khám</h2>
                <p class="text-muted mb-0">Bác sĩ phụ trách: Dr. Watson (BS001)</p>
            </div>
            <a href="gdChinhBacSi.jsp" class="btn btn-outline-secondary">
                <i class="fa-solid fa-arrow-left me-2"></i> Quay lại
            </a>
        </div>

        <div class="card card-list">
            <%
                HoSoBenhAnDAO dao = new HoSoBenhAnDAO();
                // Giả định lấy danh sách của BS001
                List<HoSoBenhAn> list = dao.getDSHoSoChoKham("BS001");
            %>

            <% if (list.isEmpty()) { %>
                <div class="status-empty">
                    <i class="fa-regular fa-folder-open fa-3x mb-3"></i>
                    <h5>Hiện tại chưa có bệnh nhân nào chờ khám.</h5>
                </div>
            <% } else { %>
                <div class="table-responsive">
                    <table class="table table-hover table-custom mb-0">
                        <thead>
                            <tr>
                                <th class="text-center" width="5%">STT</th>
                                <th width="15%">Mã Hồ Sơ</th>
                                <th width="25%">Họ tên bệnh nhân</th>
                                <th width="35%">Triệu chứng ban đầu</th>
                                <th class="text-center" width="20%">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% 
                                int stt = 0;
                                for(HoSoBenhAn hs : list) { 
                                    stt++; 
                            %>
                            <tr>
                                <td class="text-center"><%= stt %></td>
                                <td><span class="badge-id"><%= hs.getMaHoSo() %></span></td>
                                <td class="fw-bold text-dark"><%= hs.getBenhNhan().getHoTen() %></td>
                                <td class="text-secondary"><%= hs.getTrieuChung() %></td>
                                <td class="text-center">
                                    <a href="gdChiTietHoSo.jsp?maHoSo=<%= hs.getMaHoSo() %>" class="btn btn-primary btn-sm btn-exam">
                                        <i class="fa-solid fa-stethoscope me-1"></i> Chọn
                                    </a>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } %>
        </div>
        
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>