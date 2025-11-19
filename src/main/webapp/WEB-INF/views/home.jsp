<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Inventory Application</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #1c1c1c;
            color: #ccc;
            margin: 0;
            padding: 0;
        }
        .header {
            background-color: #000814;
            color: #FFFFFF;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 20px;
        }
        .footer {
            background-color: #A68868;
            color: #ffffff;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 20px;
        }
        .header .title {
            font-size: 28px; /* Increased size */
            font-weight: bold; /* Made bold */
        }
        .header .admin {
            font-size: 18px;
        }
        .container {
            display: flex;
            min-height: 100vh;
        }
        .sidebar {
            width: 200px;
            background-color: #071739;
            color: #ccc;
            padding: 20px;
            box-shadow: 2px 0 5px rgba(0, 0, 0, 0.1);
        }
        .sidebar h2 {
            color: #ffffff;
        }
        .sidebar .menu {
            list-style: none;
            padding: 0;
        }
        .sidebar .menu li {
            margin: 20px 0;
        }
        .sidebar .menu li a {
            text-decoration: none;
            color: #ccc;
            font-size: 18px;
            display: block;
            padding: 10px;
            border-radius: 4px;
            transition: background-color 0.3s;
        }
        .sidebar .menu li a:hover {
            background-color: #575757;
        }
        .content {
            flex: 1;
            padding: 20px;
            background: url('https://img.freepik.com/premium-photo/empty-wooden-table-top-with-blurred-coffee-shop-restaurant-interior-background-can-be-used-product-display_7188-1500.jpg?w=826') no-repeat center center fixed; /* Add background image */
            background-size: cover;
            color: #333; /* Changed text color for better readability on white background */
        }
        .content .image-center {
            display: flex;
            justify-content: center;
            align-items: center;
            height: calc(100vh - 120px);
        }
        .content .image-center img {
            max-width: 100%;
            height: auto;
        }
        .market-updates {
            display: flex;
            justify-content: space-around;
            flex-wrap: wrap;
            margin: 20px 0;
        }
        .market-update-gd {
            width: 23%;
            margin: 1%;
            display: flex;
            justify-content: center;
        }
        .market-update-block {
            width: 150px; /* Set width */
            height: 150px; /* Set height */
            border-radius: 50%; /* Make it circular */
            padding: 20px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff; /* Changed text color to white */
            text-align: center; /* Center-align text */
            flex-direction: column; /* Stack items vertically */
        }
        .market-update-right {
            font-size: 30px; /* Reduced font size */
        }
        .market-update-left h4, .market-update-left h3, .market-update-left p {
            margin: 5px 0; /* Reduced margins */
        }
        .clr-block-1 {
            background-color: #4caf50;
        }
        .clr-block-2 {
            background-color: #2196f3;
        }
        .clr-block-3 {
            background-color: #ff9800;
        }
        .clr-block-4 {
            background-color: #f44336;
        }
        .info-box {
            background-color: #4B6382;
            padding: 20px;
            border-radius: 10px;
            margin-top: 20px;
            text-align: center;
            color: #fff; /* Changed text color to white */
        }
        .info-box h2 {
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="title">Inventory Application</div> <!-- Increased size and bolded the title -->
        <div class="admin">Captain</div> <!-- Admin icon added -->
    </div>
    <div class="container">
        <div class="sidebar">
            <h2>Menu</h2>
            <ul class="menu">
                <li><a href="welcomeRaw">Raw Material</a></li>
                <li><a href="welcomePr">Process Material</a></li>
                <li><a href="changeP">Change Password</a></li>
                <li><a href="updateM">Update</a></li>
            </ul>
        </div>
        <div class="content">
            <!-- Market updates section with white background -->
            <section id="main-content">
                <section class="wrapper">
                    <div class="market-updates">
                        <div class="market-update-gd">
                            <div class="market-update-block clr-block-2">
                                <div class="market-update-right">
                                    <i class="fa fa-eye"> </i>
                                </div>
                                <div class="market-update-left">
                                    <h4>Optimize stock</h4>
                                    <h3>Maximize</h3>
                                    <h4>profits</h4>
                                </div>
                            </div>
                        </div>
                        <div class="market-update-gd">
                            <div class="market-update-block clr-block-1">
                                <div class="market-update-right">
                                    <i class="fa fa-apple" aria-hidden="true"></i>
                                </div>
                                <div class="market-update-left">
                                    <h4>Smart</h4>
                                    <h3>Stocking</h3>
                                    <h4>Better business</h4>
                                </div>
                            </div>
                        </div>
                        <div class="market-update-gd">
                            <div class="market-update-block clr-block-3">
                                <div class="market-update-right">
                                    <i class="fa fa-sun-o" aria-hidden="true"></i>
                                </div>
                                <div class="market-update-left">
                                    <h4>Streamline</h4>
                                    <h3>Stock</h3>
                                    <h4>processes</h4>
                                </div>
                            </div>
                        </div>
                        <div class="market-update-gd">
                            <div class="market-update-block clr-block-4">
                                <div class="market-update-right">
                                    <i class="fa fa-shopping-cart" aria-hidden="true"></i>
                                </div>
                                <div class="market-update-left">
                                    <h4>Inventory control</h4>
                                    <h3>Reduces</h3>
                                    <h4>waste</h4>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="info-box">
                        <h2>Streamline the Tracking and Management</h2>
                        <p>Deliveries, ensuring real-time visibility and accurate record-keeping. They help businesses prevent stockouts, automate reordering, and integrate with other systems for enhanced operational efficiency.</p>
                    </div>
                </section>
            </section>
            <!-- End of Market updates section -->
            
        </div>
    </div>
    <div class="footer">
        <p>&copy; 2024 Inventory Application design by Akash Shinde DS. All rights reserved.</p>
    </div>
</body>
</html>
