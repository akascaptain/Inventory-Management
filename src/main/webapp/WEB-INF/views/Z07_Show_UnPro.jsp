<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.akash.RawMaterial.*" %>
<%@ page import="com.akash.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Unavailable Process Materials</title>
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
        th {
            background-color: #007BFF;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #f1f1f1;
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
        <h1>Unavailable Process Materials</h1>
        <%
        List<ProcessMaterial> processMaterials = (List<ProcessMaterial>) request.getAttribute("unavProList");
        %>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Quantity</th>
                    <th>Unit</th>
                    <th>Cost Per Unit</th>
                </tr>
            </thead>
            <tbody>
                <% 
                if (processMaterials != null && !processMaterials.isEmpty()) {
                    for (ProcessMaterial material : processMaterials) {
                %>
                <tr>
                    <td><%= material.getProMatId() %></td>
                    <td><%= material.getProMatName() %></td>
                    <td><%= material.getProMatQuantity() %></td>
                    <td><%= material.getProMatUnit() %></td>
                    <td><%= material.getProMatCostPerUnit() %></td>
                </tr>
                <% 
                    }
                } else {
                %>
                <tr>
                    <td colspan="5" style="text-align: center;">No unavailable process materials</td>
                </tr>
                <% 
                }
                %>
            </tbody>
        </table>
    </div>
</body>
</html>
