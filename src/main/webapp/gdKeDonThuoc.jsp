<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.phongkham.dao.ThuocDAO, com.phongkham.model.Thuoc, java.util.List" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Kê đơn thuốc</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            padding: 20px;
            background-color: #fff;
        }
        .container-custom { max-width: 950px; margin: 0 auto; }
        h2.page-title { text-align: center; text-transform: uppercase; margin-bottom: 30px; font-weight: 400; }
        .table-custom { width: 100%; border-collapse: collapse; border: 1px solid #000; margin-bottom: 20px; }
        .table-custom th, .table-custom td { border: 1px solid #000; padding: 8px; vertical-align: middle; }
        .table-custom th { font-weight: bold; background-color: #fff; }
        .input-search, .input-guidance { width: 100%; padding: 5px; border: 1px solid #000; }
        .input-qty { width: 80px; padding: 5px; text-align: right; border: 1px solid #ccc; }
        .input-instruction { width: 100%; padding: 5px; border: none; border-bottom: 1px dashed #ccc; outline: none; }
        .input-instruction:focus { border-bottom: 1px solid #000; background-color: #f9f9f9; }
        .btn-green { background-color: #00FF00; border: 1px solid #000; color: #000; padding: 5px 20px; font-weight: bold; cursor: pointer; width: 100px; }
        .btn-save { background-color: #00FF00; border: 1px solid #000; color: #000; padding: 10px 40px; font-weight: bold; font-size: 1.1rem; cursor: pointer; width: 300px; }
        .btn-cyan { background-color: #00FFFF; border: 1px solid #000; color: #000; padding: 5px 15px; font-weight: bold; cursor: pointer; width: 100%; }
        .btn-grey { background-color: #A0A0A0; border: 1px solid #000; color: #000; padding: 10px 20px; font-weight: bold; cursor: pointer; text-decoration: none; display: inline-block; width: 300px; text-align: center; }
        .btn-delete { color: red; font-weight: bold; cursor: pointer; border: none; background: none; }
    </style>

    <script>
    // Lấy Mã hồ sơ 
    const MA_HO_SO = '<%= request.getParameter("maHoSo") %>';
    const STORAGE_KEY = 'donThuoc_temp_' + MA_HO_SO;

    var listThuoc = [];

    window.onload = function() {
        // Kiểm tra xem trong bộ nhớ trình duyệt có danh sách cũ không
        var savedData = localStorage.getItem(STORAGE_KEY);
        if (savedData) {
            listThuoc = JSON.parse(savedData);
            hienThiBang();
        }
    };

    // Hàm lưu danh sách vào bộ nhớ
    function saveToStorage() {
        localStorage.setItem(STORAGE_KEY, JSON.stringify(listThuoc));
    }

    // Hàm thêm thuốc 
    function themVaoDon(id, ten, donVi, tonKho) {
        // Thêm mặc định 1 viên/đơn vị nếu chưa tồn tại
        var daTonTai = false;
        for (var i = 0; i < listThuoc.length; i++) {
            if (listThuoc[i].maThuoc === id) {
                // cộng thêm 1, nhưng không vượt quá tồn kho
                var newQty = parseInt(listThuoc[i].soLuong) + 1;
                if (newQty > tonKho) { alert("Không thể thêm, tồn kho không đủ! (Tồn: " + tonKho + ")"); return; }
                listThuoc[i].soLuong = newQty;
                daTonTai = true;
                break;
            }
        }

        if (!daTonTai) {
            listThuoc.push({ maThuoc: id, tenThuoc: ten, soLuong: 1, cachDung: "", tonKho: tonKho });
        }

        hienThiBang();
        saveToStorage(); 
    }

    function xoaThuoc(index) {
        if (confirm("Bạn có chắc muốn xóa thuốc này?")) {
            listThuoc.splice(index, 1);
            hienThiBang();
            saveToStorage(); 
        }
    }

    function hienThiBang() {
        var html = "";
        for (var i = 0; i < listThuoc.length; i++) {
            html += "<tr>";
            html += "<td class='text-center'>" + (i + 1) + "</td>";
            html += "<td>" + listThuoc[i].tenThuoc + "</td>";

            // Cột nhập số lượng 
            html += "<td class='text-center'><input type='number' min='1' class='input-qty' value='" + listThuoc[i].soLuong + "' oninput='capNhatSoLuong(" + i + ", this.value)'></td>";

            // Cột nhập hướng dẫn
            var huongDanValue = listThuoc[i].cachDung ? listThuoc[i].cachDung : "";
            html += "<td><input type='text' class='input-instruction' placeholder='Sáng... Chiều...' value='" + huongDanValue + "' oninput='capNhatCachDung(" + i + ", this.value)'></td>";

            // Nút xóa 
            html += "<td class='text-center'><button type='button' class='btn-delete' style='color:red; border:none; background:none; font-weight:bold;' onclick='xoaThuoc(" + i + ")'>Xóa</button></td>";
            html += "</tr>";
        }
        document.getElementById("bodyTable").innerHTML = html;
    }

    // Cập nhật cách dùng
    function capNhatCachDung(index, value) {
        listThuoc[index].cachDung = value;
        saveToStorage(); 
    }

    // Cập nhật số lượng trong bảng đã chọn 
    function capNhatSoLuong(index, value) {
        var num = parseInt(value);
        if (isNaN(num) || num <= 0) {
            // nếu không hợp lệ, đặt lại 1
            listThuoc[index].soLuong = 1;
            alert("Số lượng phải là số nguyên dương.");
        } else if (num > listThuoc[index].tonKho) {
            listThuoc[index].soLuong = listThuoc[index].tonKho;
            alert("Không đủ tồn kho. Đã đặt tối đa: " + listThuoc[index].tonKho);
        } else {
            listThuoc[index].soLuong = num;
        }
        hienThiBang(); 
        saveToStorage();
    }

    // HÀM LƯU ĐƠN 
    function luuDon() {
        if (listThuoc.length === 0) { alert("Chưa chọn thuốc nào!"); return; }
        var idxMissing = -1;
                for (var i = 0; i < listThuoc.length; i++) {
                    var cd = listThuoc[i].cachDung || "";
                    if (cd.trim() === "") { idxMissing = i; break; }
                }
                if (idxMissing !== -1) {
                    var tenThuoc = listThuoc[idxMissing].tenThuoc || "";
                    if (!confirm("Thuốc \"" + tenThuoc + "\" chưa nhập hướng dẫn. Bạn có muốn tiếp tục lưu không?")) {
                        // đưa con trỏ về ô hướng dẫn của thuốc đầu tiên chưa nhập
                        hienThiBang();
                        var inputs = document.querySelectorAll("#bodyTable .input-instruction");
                        if (inputs && inputs[idxMissing]) inputs[idxMissing].focus();
                        return;
                    }
                }
        // 1. Đổ dữ liệu vào input ẩn
        document.getElementById("jsonThuoc").value = JSON.stringify(listThuoc);

        // Lấy lời dặn chung
        var loiDanObj = document.getElementById("txtLoiDan");
        if (loiDanObj) {
            document.getElementById("hiddenLoiDan").value = loiDanObj.value;
        }

        // Khi đã quyết định lưu, ta phải xóa bộ nhớ tạm để lần sau vào lại là bảng trắng
        localStorage.removeItem(STORAGE_KEY);

        // 3. Submit form đi
        document.getElementById("formLuu").submit();
    }

    //HÀM HỦY BỎ
    function huyBo() {
        if (confirm("Bạn có chắc muốn hủy đơn thuốc này? Dữ liệu đã chọn sẽ bị mất.")) {
            // Xóa bộ nhớ tạm khi hủy
            localStorage.removeItem(STORAGE_KEY);
            // Quay về trang chi tiết
            window.location.href = "gdChiTietHoSo.jsp?maHoSo=" + MA_HO_SO;
        }
    }
</script>
</head>
<body>

    <div class="container-custom">
        <h2 class="page-title">KÊ ĐƠN THUỐC</h2>

        <form method="get">
            <input type="hidden" name="maHoSo" value="<%= request.getParameter("maHoSo") %>">
            <div class="d-flex mb-4">
                <div style="width: 150px; padding-top: 5px; font-weight: bold;">Tìm kiếm thuốc:</div>
                <div style="flex-grow: 1;">
                    <input type="text" name="tuKhoa" class="input-search" value="<%= request.getParameter("tuKhoa") == null ? "" : request.getParameter("tuKhoa") %>">
                </div>
                <div>
                    <button type="submit" class="btn-green">Tìm</button>
                </div>
            </div>
        </form>

        <div class="mb-4">
            <div style="font-weight: bold; margin-bottom: 5px;">Kết quả tìm kiếm:</div>
            <table class="table-custom">
                <thead>
                    <tr>
                        <th width="40%">Tên thuốc</th>
                        <th width="15%">Đơn vị</th>
                        <th width="20%"></th> 
                    </tr>
                </thead>
                <tbody>
                    <%
                        String tuKhoa = request.getParameter("tuKhoa");
                        if(tuKhoa != null && !tuKhoa.isEmpty()) {
                            ThuocDAO dao = new ThuocDAO();
                            List<Thuoc> searchList = dao.timKiemThuoc(tuKhoa);
                            
                            if(searchList.isEmpty()) {
                    %>
                        <tr><td colspan="4" class="text-center text-danger">Không tìm thấy thuốc nào!</td></tr>
                    <%      } else {
                                for(Thuoc t : searchList) { 
                    %>
                        <tr>
                            <td>
                                <strong><%= t.getTenThuoc() %></strong><br/>
                            </td>
                            <td><%= t.getDonViTinh() %></td>
                            <!-- <td>
                                <input type="number" id="qty_<%= t.getMaThuoc() %>" class="input-qty" min="1" max="<%= t.getSoLuongTon() %>">
                            </td> -->
                            <td>
                                <button class="btn-cyan" onclick="themVaoDon('<%= t.getMaThuoc() %>', '<%= t.getTenThuoc() %>', '<%= t.getDonViTinh() %>',)">Chọn</button>
                            </td>
                        </tr>
                    <%          }
                            }
                        } else {
                    %>
                        <tr><td colspan="4" class="text-center text-muted"><i>Nhập tên thuốc và bấm Tìm</i></td></tr>
                    <%  } %>
                </tbody>
            </table>
        </div>

        <div class="mb-4">
            <div style="font-weight: bold; margin-bottom: 5px;">Danh sách thuốc đã chọn:</div>
            <table class="table-custom">
                <thead>
                    <tr>
                        <th width="5%" class="text-center">STT</th>
                        <th width="35%">Tên thuốc</th>
                        <th width="10%" class="text-center">Số lượng</th>
                        <th width="40%">Hướng dẫn</th> 
                        <th width="10%"></th> </tr>
                </thead>
                <tbody id="bodyTable"></tbody>
            </table>
        </div>

        <div class="mb-4 d-flex">
            <div style="font-weight: bold; width: 150px;">Lời dặn chung:</div>
            <div style="flex-grow: 1;">
                <textarea id="txtLoiDan" class="input-search" style="height: 60px; border: 2px solid #000;" placeholder="Lời dặn chung cho cả đơn..."></textarea>
            </div>
        </div>

        <div class="text-center">
            <form id="formLuu" action="doLuuDonThuoc.jsp" method="post">
                <input type="hidden" name="maHoSo" value="<%= request.getParameter("maHoSo") %>">
                <input type="hidden" name="jsonThuoc" id="jsonThuoc">
                <input type="hidden" name="loiDan" id="hiddenLoiDan">
                
                <button type="button" class="btn-save mb-3" onclick="luuDon()">Lưu đơn thuốc</button>
            </form>
            
            <button type="button" class="btn-grey" onclick="huyBo()">Huỷ bỏ</button>
        </div>

    </div>
</body>
</html>