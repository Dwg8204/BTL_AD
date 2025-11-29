<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang chủ Bác Sĩ | Hệ thống Phòng khám</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

    <style>
        body {
            background-color: #e3f2fd; 
            height: 100vh; 
            display: flex;
            align-items: center; /* Căn giữa dọc */
            justify-content: center; /* Căn giữa ngang */
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .card-welcome {
            border: none;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            background: white;
            text-align: center;
            padding: 40px;
            width: 100%;
            max-width: 500px;
        }
        .avatar-icon {
            font-size: 80px;
            color: #0d6efd; 
            margin-bottom: 20px;
            background: #e7f1ff;
            width: 120px;
            height: 120px;
            line-height: 120px;
            border-radius: 50%;
            display: inline-block;
        }
        .doctor-name {
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 5px;
        }
        .doctor-role {
            color: #7f8c8d;
            margin-bottom: 30px;
        }
        .btn-action {
            width: 100%;
            padding: 15px;
            font-size: 18px;
            font-weight: 600;
            border-radius: 10px;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: all 0.3s;
        }
        .btn-action:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(13, 110, 253, 0.3);
        }
    </style>
</head>
<body>

    <div class="card-welcome">
        <div class="avatar-icon">
            <i class="fa-solid fa-user-doctor"></i>
        </div>

        <h2 class="doctor-name">Xin chào bác sĩ</h2>
        <p class="doctor-role">Mã nhân viên: <span class="badge bg-secondary">BS001</span></p>

        <hr class="my-4">

        <p class="text-muted mb-4">Chọn chức năng làm việc hôm nay:</p>
        
        <a href="gdQuanLyKham.jsp" class="btn btn-primary btn-lg btn-action">
            <i class="fa-solid fa-stethoscope me-2"></i> Quản lý khám bệnh
        </a>
        
        <div class="mt-3">
            <a href="#" class="text-decoration-none text-secondary" onclick="alert('Chức năng Đăng xuất chưa làm!')">
                <small><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</small>
            </a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>