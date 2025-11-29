<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.phongkham.dao.YeuCauChuyenKhoaDAO, com.phongkham.dao.DichVuDAO" %>
<%@ page import="com.phongkham.model.YeuCauChuyenKhoa, com.phongkham.model.DichVu" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chẩn đoán</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <style>
        body {
            font-family: 'Times New Roman', Times, serif; /* Phông chữ kiểu văn bản hành chính */
            padding: 20px;
            background-color: #fff;
        }
        .container-custom {
            max-width: 900px;
            margin: 0 auto;
            border: 1px solid #000; /* Viền bao quanh khung nếu thích */
            padding: 30px;
            background: white;
        }
        h2.page-title {
            text-align: center;
            text-transform: uppercase;
            margin-bottom: 40px;
            font-weight: bold;
        }
        .form-row {
            display: flex;
            margin-bottom: 30px;
        }
        .form-label-col {
            width: 25%; /* Cột nhãn rộng 25% */
            font-size: 1.2rem;
            padding-right: 15px;
            display: flex;
            align-items: flex-start; /* Căn chữ lên trên */
        }
        .form-content-col {
            width: 75%; /* Cột nội dung rộng 75% */
        }
        
        /* Style cho bảng */
        .table-result {
            width: 100%;
            border-collapse: collapse;
            border: 1px solid #000;
        }
        .table-result th, .table-result td {
            border: 1px solid #000;
            padding: 8px 15px;
            text-align: center;
        }
        .table-result th {
            font-weight: bold;
            background-color: #f0f0f0;
        }
        
        /* Textarea chẩn đoán */
        .txt-diagnosis {
            width: 100%;
            height: 150px;
            border: 2px solid #000;
            padding: 10px;
            font-size: 1.1rem;
        }

        /* Nút Lưu màu Cyan */
        .btn-cyan {
            background-color: #00FFFF; /* Màu xanh Cyan chuẩn */
            border: 1px solid #000;
            color: #000;
            padding: 10px 50px;
            font-size: 1.2rem;
            cursor: pointer;
            transition: opacity 0.3s;
        }
        .btn-cyan:hover {
            opacity: 0.8;
        }
        .text-none {
            font-style: italic;
            font-size: 1.1rem;
            color: #555;
            padding-top: 5px;
        }
    </style>
</head>
<body>

    <div class="container-custom">
        <% String maHoSo = request.getParameter("maHoSo"); %>

        <h2 class="page-title">CHẨN ĐOÁN</h2>

        <form action="doLuuChanDoan.jsp" method="post">
            <input type="hidden" name="maHoSo" value="<%= maHoSo %>">

            <div class="form-row">
                <div class="form-label-col">
                    Kết quả cận lâm sàng:
                </div>
                <div class="form-content-col">
                    <%
                        YeuCauChuyenKhoaDAO dao = new YeuCauChuyenKhoaDAO();
                        List<YeuCauChuyenKhoa> list = dao.getKetQuaCLS(maHoSo);
                        
                        // LOGIC KIỂM TRA: Nếu list rỗng thì hiện chữ "Không có"
                        if(list.isEmpty()) {
                    %>
                        <div class="text-none">Không có yêu cầu chuyên khoa</div>
                    <% 
                        } else { 
                    %>
                        <table class="table-result">
                            <thead>
                                <tr>
                                    <th>Dịch vụ</th> <th>Kết quả</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for(YeuCauChuyenKhoa yc : list) { %>
                                <tr>
                                    <td>Dịch vụ kỹ thuật</td> 
                                    <td><%= yc.getKetQuaCLS() %></td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    <% } %>
                </div>
            </div>

            <div class="form-row">
                <div class="form-label-col">
                    <label for="ketQua">Chẩn đoán:</label>
                </div>
                <div class="form-content-col">
                    <textarea id="ketQua" name="ketQua" class="txt-diagnosis" required></textarea>
                </div>
            </div>

            <div class="text-center mt-4">
                <button type="submit" class="btn btn-cyan">Lưu</button>
            </div>
            
            <div class="text-center mt-3">
                 <a href="gdChiTietHoSo.jsp?maHoSo=<%= maHoSo %>" class="text-decoration-none text-secondary">Quay lại</a>
            </div>

        </form>
    </div>

</body>
</html>