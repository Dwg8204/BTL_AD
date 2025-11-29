<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.phongkham.dao.HoSoBenhAnDAO" %>
<%@ page import="com.phongkham.model.HoSoBenhAn" %>
<%@ page import="java.text.SimpleDateFormat" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi tiết Hồ sơ | Phòng khám</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

    <style>
        body {
            background-color: #e3f2fd;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            padding-bottom: 50px;
        }
        .main-container {
            max-width: 900px;
            margin: 40px auto;
        }
        .card-profile {
            border: none;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            overflow: hidden;
        }
        .card-header-custom {
            background-color: white;
            border-bottom: 2px solid #f0f0f0;
            padding: 20px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .patient-avatar {
            width: 80px;
            height: 80px;
            background-color: #e7f1ff;
            color: #0d6efd;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 35px;
            margin-right: 20px;
        }
        .info-label {
            font-weight: 600;
            color: #6c757d;
            margin-bottom: 5px;
        }
        .info-value {
            font-size: 1.1rem;
            color: #2c3e50;
            font-weight: 500;
            margin-bottom: 20px;
            border-bottom: 1px dashed #dee2e6;
            padding-bottom: 5px;
        }
        .btn-action-card {
            border: none;
            border-radius: 15px;
            padding: 25px 15px;
            text-align: center;
            transition: all 0.3s;
            height: 100%;
            display: block;
            text-decoration: none;
            color: white;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .btn-action-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 15px rgba(0,0,0,0.2);
            color: white;
        }
        .bg-gradient-1 { background: linear-gradient(45deg, #11998e, #38ef7d); } /* Màu xanh lá (Yêu cầu) */
        .bg-gradient-2 { background: linear-gradient(45deg, #FF8008, #FFC837); } /* Màu cam (Chẩn đoán) */
        .bg-gradient-3 { background: linear-gradient(45deg, #2193b0, #6dd5ed); } /* Màu xanh dương (Kê đơn) */
        
        .action-icon {
            font-size: 30px;
            margin-bottom: 10px;
            display: block;
        }
        .action-title {
            font-size: 1.1rem;
            font-weight: 700;
            text-transform: uppercase;
        }
    </style>
</head>
<body>

    <div class="container main-container">
        <%
            String maHoSo = request.getParameter("maHoSo");
            HoSoBenhAnDAO dao = new HoSoBenhAnDAO();
            HoSoBenhAn hs = dao.getChiTietHoSo(maHoSo);
            
            // Format ngày sinh (nếu có)
            SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
            String ngaySinh = "Chưa cập nhật";
            // if(hs.getBenhNhan().getNgaySinh() != null) { ngaySinh = sdf.format(hs.getBenhNhan().getNgaySinh()); }
        %>

        <div class="mb-3">
            <a href="gdQuanLyKham.jsp" class="btn btn-outline-secondary btn-sm rounded-pill px-3">
                <i class="fa-solid fa-arrow-left me-2"></i> Quay lại danh sách
            </a>
        </div>

        <div class="card card-profile mb-4">
            <div class="card-header-custom">
                <h4 class="mb-0 text-primary fw-bold"><i class="fa-solid fa-file-medical me-2"></i>CHI TIẾT HỒ SƠ</h4>
                <span class="badge bg-secondary p-2">Mã HS: <%= maHoSo %></span>
            </div>
            <div class="card-body p-4">
                <div class="d-flex align-items-start">
                    <div class="patient-avatar">
                        <i class="fa-solid fa-user-injured"></i>
                    </div>
                    
                    <div class="flex-grow-1">
                        <div class="row">
                            <div class="col-md-6 border-end">
                                <h5 class="text-uppercase text-primary mb-3">Thông tin cá nhân</h5>
                                
                                <div class="info-label">Họ và tên:</div>
                                <div class="info-value"><%= hs.getBenhNhan().getHoTen() %></div>

                                <div class="row">
                                    <div class="col-6">
                                        <div class="info-label">Ngày sinh:</div>
                                        <div class="info-value">01/01/1990</div> </div>
                                    <div class="col-6">
                                        <div class="info-label">Giới tính:</div>
                                        <div class="info-value">Nam</div> </div>
                                </div>
                            </div>

                            <div class="col-md-6 ps-md-4">
                                <h5 class="text-uppercase text-danger mb-3">Thông tin khám</h5>
                                
                                <div class="info-label">Triệu chứng ban đầu:</div>
                                <div class="info-value text-danger fw-bold"><%= hs.getTrieuChung() %></div>

                                <div class="info-label">Kết quả Chẩn đoán:</div>
                                <div class="info-value">
                                    <% if(hs.getKetQuaChanDoan() == null || hs.getKetQuaChanDoan().isEmpty()) { %>
                                        <span class="badge bg-warning text-dark"><i class="fa-solid fa-circle-exclamation me-1"></i> Chưa có chẩn đoán</span>
                                    <% } else { %>
                                        <span class="text-success fw-bold"><i class="fa-solid fa-check-circle me-1"></i> <%= hs.getKetQuaChanDoan() %></span>
                                    <% } %>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="row g-3">
            <div class="col-md-4">
                <a href="gdYeuCauChuyenKhoa.jsp?maHoSo=<%= maHoSo %>" class="btn-action-card bg-gradient-1">
                    <i class="fa-solid fa-microscope action-icon"></i>
                    <div class="action-title">1. Yêu cầu chuyên khoa</div>
                    <small class="d-block mt-2 text-white-50">Xét nghiệm, X-Quang, Siêu âm...</small>
                </a>
            </div>

            <div class="col-md-4">
                <a href="gdChanDoan.jsp?maHoSo=<%= maHoSo %>" class="btn-action-card bg-gradient-2">
                    <i class="fa-solid fa-user-doctor action-icon"></i>
                    <div class="action-title">2. Nhập chẩn đoán</div>
                    <small class="d-block mt-2 text-white-50">Kết luận bệnh sau khi có KQ CLS</small>
                </a>
            </div>

            <div class="col-md-4">
                <a href="gdKeDonThuoc.jsp?maHoSo=<%= maHoSo %>" class="btn-action-card bg-gradient-3">
                    <i class="fa-solid fa-pills action-icon"></i>
                    <div class="action-title">3. Kê đơn thuốc</div>
                    <small class="d-block mt-2 text-white-50">Chọn thuốc và in đơn</small>
                </a>
            </div>
        </div>

    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>