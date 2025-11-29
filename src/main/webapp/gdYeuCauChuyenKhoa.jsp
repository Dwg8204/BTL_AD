<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.phongkham.dao.DichVuDAO, com.phongkham.model.DichVu, java.util.List" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tạo Yêu cầu Chuyên khoa | Phòng khám</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

    <style>
        body {
            background-color: #e3f2fd;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .card-form {
            width: 100%;
            max-width: 600px;
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        .card-header-custom {
            background: linear-gradient(45deg, #11998e, #38ef7d); 
            color: white;
            padding: 20px;
            text-align: center;
        }
        .form-label {
            font-weight: 600;
            color: #495057;
        }
        .btn-submit {
            background-color: #11998e;
            border: none;
            padding: 12px;
            font-size: 1.1rem;
            font-weight: 600;
            width: 100%;
            transition: all 0.3s;
        }
        .btn-submit:hover {
            background-color: #0e857b;
            transform: translateY(-2px);
        }
        .form-select-lg {
            border-radius: 10px;
            padding: 15px;
            font-size: 1rem;
            border: 1px solid #ced4da;
        }
        .form-select-lg:focus {
            border-color: #38ef7d;
            box-shadow: 0 0 0 0.25rem rgba(56, 239, 125, 0.25);
        }
    </style>
</head>
<body>

    <div class="container">
        <div class="card card-form mx-auto">
            
            <div class="card-header-custom">
                <h4 class="mb-0 text-uppercase"><i class="fa-solid fa-microscope me-2"></i>Tạo Yêu cầu Cận lâm sàng</h4>
            </div>

            <div class="card-body p-4 p-md-5">
                
                <% String maHoSo = request.getParameter("maHoSo"); %>

                <div class="alert alert-light border text-center mb-4">
                    Đang tạo yêu cầu cho Mã hồ sơ: <span class="badge bg-secondary"><%= maHoSo %></span>
                </div>

                <form action="doTaoYeuCau.jsp" method="post">
                    <input type="hidden" name="maHoSo" value="<%= maHoSo %>">
                    
                    <input type="hidden" name="phongThucHien" value="P.XetNghiem"> 

                    <div class="mb-4">
                        <label class="form-label"><i class="fa-solid fa-list-ul me-2"></i>Chọn loại dịch vụ kỹ thuật:</label>
                        <select name="maDichVu" class="form-select form-select-lg" required>
                            <option value="" selected disabled>-- Vui lòng chọn dịch vụ --</option>
                            <%
                                DichVuDAO dao = new DichVuDAO();
                                for(DichVu dv : dao.getDSDichVu()) {
                            %>
                            <option value="<%= dv.getMaDichVu() %>">
                                <%= dv.getTenDichVu() %>
                            </option>
                            <% } %>
                        </select>
                    </div>

                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-primary btn-submit text-white">
                            <i class="fa-solid fa-paper-plane me-2"></i> Tạo
                        </button>
                        
                        <a href="gdChiTietHoSo.jsp?maHoSo=<%= maHoSo %>" class="btn btn-outline-secondary mt-2 border-0">
                            <i class="fa-solid fa-xmark me-2"></i> Hủy bỏ
                        </a>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>