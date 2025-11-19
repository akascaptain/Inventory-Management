<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Inventory Application</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #353534;
            color: #ccc;
            margin: 0;
            padding: 0;
        }
        .header, .footer {
            background-color: #031930;
            color: #fff;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 20px;
        }
        
        
        .header h1 {
            font-size: 28px; /* Increased size */
            font-weight: bold; /* Made bold */
            margin: 0;
        }
        .container {
            display: flex;
            min-height: 100vh;
        }
        .menu-container {
            flex: 1;
            padding: 20px;
        }
        .menu-container table {
            width: 100%;
            border-collapse: collapse;
            background-color: #ffffff; /* White background for table */
        }
        .menu-container table thead th {
            background-color: #000000;
            color: #fff;
            padding: 12px;
            text-align: left;
        }
        .menu-container table tbody td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }
        .menu-container table tbody td a {
            text-decoration: none;
            color: #fff;
            font-size: 18px;
            display: block;
            padding: 15px;
            border-radius: 4px;
            transition: background-color 0.3s;
        }
        .menu-container table tbody td a:hover {
            background-color: #f0f0f0;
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
            background-color: #444;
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
        <h1><i class="fas fa-cogs"></i> Raw Items Menu</h1>
    </div>
    <div class="container">
        <div class="menu-container">
            <table>
                <thead>
                    <tr>
                        <th>MENU</th>
                    </tr>
                </thead>
                <tbody>
                    <tr style="background-color: #FEBA53; color: #000000;">
                        <td><a href="ADD_RawMate" style="color: #000000;"><i class="fas fa-plus"></i> Add Raw Items</a></td>
                    </tr>
                    <tr style="background-color: #8A5438;">
                        <td><a href="View_RawMate"><i class="fas fa-eye"></i> View Raw Items</a></td>
                    </tr>
                    <tr style="background-color: #081A2D;">
                        <td><a href="updateRM"><i class="fas fa-edit"></i> Update Raw Items</a></td>
                    </tr>
                    <tr style="background-color: #05355D;">
                        <td><a href="issRaw"><i class="fas fa-plus"></i> Issue Raw Material</a></td>
                    </tr>
                    <tr style="background-color: #15608B;">
                        <td><a href="View_Rawissue"><i class="fas fa-eye"></i> View All Issued Raw Items</a></td>
                    </tr>
                    <tr style="background-color: #548ABE;">
                        <td><a href="showUnavRaw"><i class="fas fa-exclamation-triangle"></i> View All Unavailable Items</a></td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
    <div class="footer">
        <p>&copy; 2024 Inventory Application design by Akash Shinde DS. All rights reserved.</p>
    </div>
</body>
</html>
