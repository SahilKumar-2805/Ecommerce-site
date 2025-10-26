<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Admin Panel</title>
    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            display: flex;
            height: 100vh;
            overflow: hidden;
            background-color: #ffffff;
            color: #333;
        }

        /* Navbar */
        .navbar {
            width: 250px;
            background: linear-gradient(135deg, #1e1e2f, #2e2e4e);
            display: flex;
            flex-direction: column;
            padding: 25px 20px;
            box-shadow: 2px 0 10px rgba(0,0,0,0.1);
            transition: width 0.3s ease;
        }

        .navbar h2 {
            font-size: 1.4rem;
            margin-bottom: 8px;
            color: #ffde59;
        }

        .navbar h3 {
            font-size: 1rem;
            margin-bottom: 30px;
            color: #fff;
            font-weight: 400;
        }

        .nav-item {
            padding: 14px 18px;
            border-radius: 10px;
            cursor: pointer;
            color: #ffffff;
            background-color: transparent;
            transition: all 0.3s ease;
            margin-bottom: 10px;
            font-size: 1rem;
        }

        .nav-item:hover {
            background-color: #ffde59;
            color: #1e1e2f;
            transform: translateX(6px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }

        .nav-item.active {
            background-color: #ffde59;
            color: #1e1e2f;
            font-weight: bold;
        }

        /* Content Section */
        .content {
            flex-grow: 1;
            padding: 40px;
            overflow-y: auto;
            background-color: #ffffff;
            height: 100vh;
        }

        /* Sections styling */
        .section {
            background-color: #fff;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            min-height: 85vh;
        }

        /* Scrollbar */
        ::-webkit-scrollbar {
            width: 8px;
        }

        ::-webkit-scrollbar-thumb {
            background: #bbb;
            border-radius: 4px;
        }

        ::-webkit-scrollbar-thumb:hover {
            background: #999;
        }

        /* Responsive design */
        @media (max-width: 900px) {
            .navbar {
                width: 200px;
                padding: 20px;
            }
            .nav-item {
                padding: 10px 12px;
                font-size: 0.95rem;
            }
            .content {
                padding: 20px;
            }
        }

        @media (max-width: 600px) {
            body {
                flex-direction: column;
            }
            .navbar {
                width: 100%;
                flex-direction: row;
                overflow-x: auto;
                padding: 10px;
                justify-content: space-around;
            }
            .nav-item {
                flex: 1;
                text-align: center;
                margin-bottom: 0;
                border-radius: 6px;
            }
            .content {
                height: auto;
                min-height: calc(100vh - 60px);
            }
        }
    </style>
</head>
<body>
    <div class="navbar">
        <h2>Welcome</h2>
        <h3>Admin Name</h3>

        <div class="nav-item active" onclick="showSection('dashboard')">Dashboard Overview</div>
        <div class="nav-item" onclick="showSection('product')">Product Management</div>
        <div class="nav-item" onclick="showSection('user')">User Management</div>
        <div class="nav-item" onclick="showSection('order')">Order Management</div>
        <div class="nav-item" onclick="showSection('analytics')">Analytics</div>
        <div class="nav-item" onclick="showSection('settings')">Settings</div>
    </div>

    <div class="content" id="content">
        <!-- Dashboard Section -->
        <div id="dashboard" class="section">
            <jsp:include page="dashboard.jsp" />
        </div>

        <!-- Product Management Section -->
        <div id="product" class="section" style="display: none;">
            <jsp:include page="Product_management.jsp" />
        </div>

        <!-- User Management Section -->
        <div id="user" class="section" style="display: none;">
            <jsp:include page="User_management.jsp" />
        </div>

        <!-- Order Management Section -->
        <div id="order" class="section" style="display: none;">
            <jsp:include page="Order_management.jsp" />
        </div>

        <!-- Analytics -->
        <div id="analytics" class="section" style="display: none;">
            <h2>Analytics Section</h2>
        </div>

        <!-- Settings -->
        <div id="settings" class="section" style="display: none;">
            <h2>Settings Section</h2>
        </div>
    </div>

    <script>
        function showSection(sectionId) {
            document.querySelectorAll('.section').forEach(sec => sec.style.display = 'none');
            document.querySelectorAll('.nav-item').forEach(nav => nav.classList.remove('active'));

            document.getElementById(sectionId).style.display = 'block';
            document.querySelector(`.nav-item[onclick="showSection('${sectionId}')"]`).classList.add('active');
        }
    </script>
</body>
</html>
