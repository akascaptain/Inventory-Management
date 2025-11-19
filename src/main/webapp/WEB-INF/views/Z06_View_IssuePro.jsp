<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@page import="com.akash.Dao.*"%>
<%@page import="com.akash.RawMaterial.*"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Issued Process Material Logs</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
            background-image: url('https://i.pinimg.com/originals/35/b2/0e/35b20e9a6d084519e99d97fe7b17ef8f.jpg');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 80%;
            margin: 20px auto;
            padding: 20px;
            background-color: #fff;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
        }
        h1 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        table, th, td {
            border: 1px solid #ccc;
        }
        th, td {
            padding: 12px;
            text-align: left;
        }
        .header-row {
            background-color: #4CAF50; /* Header row color */
            color: white;
        }
        .sub-header-row {
            background-color: #f2f2f2; /* Sub-header row color */
            color: #333;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #f1f1f1;
        }
        button {
            padding: 5px 10px;
            background-color: #007BFF;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover {
            background-color: #0056b3;
        }
        a {
            color: #007BFF;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>View Issued Process Material Logs</h1>
        <table>
            <thead>
                <tr class="header-row">
                    <th colspan="8" style="text-align: center;">Issued Process Material Details</th>
                </tr>
                <tr class="sub-header-row">
                    <th>ID</th>
                    <th>Issuer Name</th>
                    <th>Quantity</th>
                    <th>Date</th>
                    <th>Process ID</th>
                    <th>Material Name</th>
                    <th>Time</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% 
                List<IssueProMat> issueProMats = (List<IssueProMat>) request.getAttribute("issueProMatList");
                if (issueProMats != null && !issueProMats.isEmpty()) {
                    for (IssueProMat r : issueProMats) { %>
                <tr>
                    <td><%= r.getpId() %></td>
                    <td><%= r.getpProUserName() %></td>
                    <td><%= r.getpProquantity() %></td>
                    <td><%= r.getpProDate() %></td>
                    <td><%= r.getpProId() %></td>
                    <td><%= r.getpProName() %></td>
                    <td><%= r.getpProTime() %></td>
                    <td>
                        <form action="delIssuePro" method="post">
                            <input type="hidden" name="pId" value="<%= r.getpId() %>">
                            <button type="submit">Delete</button>
                        </form>
                    </td>
                </tr>
                <% } } %>
            </tbody>
        </table>
    </div>
</body>
</html>
