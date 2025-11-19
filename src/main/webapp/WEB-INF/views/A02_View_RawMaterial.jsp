<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.akash.RawMaterial.*" %>
<%@ page import="com.akash.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Materials</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
            background-image: url('https://i.pinimg.com/originals/7e/d5/df/7ed5df8f1ef53b18ab767511bbc2be34.jpg');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 80%;
            margin: 50px auto;
            padding: 20px;
            background-color: rgba(255, 255, 255, 0.9);
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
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
            border: 1px solid #ddd;
        }
        th, td {
            padding: 15px;
            text-align: left;
        }
        th {
            background-color: #007BFF;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        tr:hover {
            background-color: #ddd;
        }
        a {
            color: #007BFF;
            text-decoration: none;
            padding: 5px 10px;
            border: 1px solid #007BFF;
            border-radius: 4px;
            transition: background-color 0.3s, color 0.3s;
        }
        a:hover {
            background-color: #007BFF;
            color: white;
        }
        button {
            padding: 5px 10px;
            background-color: #FF4136;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        button:hover {
            background-color: #e03e2d;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>View Materials</h1>
        <%
        List<RawMaterial> rawMaterials = (List<RawMaterial>) request.getAttribute("rawMaterialList");
        %>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Quantity</th>
                    <th>Unit</th>
                    <th>Cost Per Unit</th>
                    <th>Status</th>
                    <th>Issue</th>
                    <th>Delete</th>
                </tr>
            </thead>
            <tbody>
                <% 
                if (rawMaterials != null && !rawMaterials.isEmpty()) {
                    for (RawMaterial material : rawMaterials) {
                %>
                <tr>
                    <td><%= material.getRawId() %></td>
                    <td><%= material.getRawName() %></td>
                    <td><%= material.getRawQuantity() %></td>
                    <td><%= material.getRawUnit() %></td>
                    <td><%= material.getRawCostPerUnit() %></td>
                    <td><%= (material.getRawQuantity() == 0) ? "Unavailable" : "Available" %></td>
                    <td>
                        <a href="issRaw?Rid=<%=material.getRawId()%>">Issue</a>
                    </td>
                    <td>
                        <form action="delraw" method="post" style="display:inline;">
                            <input type="hidden" name="rawId" value="<%= material.getRawId() %>">
                            <button type="submit">Delete</button>
                        </form>
                    </td>
                </tr>
                <% 
                    }
                } else {
                %>
                <tr>
                    <td colspan="8" style="text-align: center;">No materials found</td>
                </tr>
                <% 
                } 
                %>
            </tbody>
        </table>
    </div>
</body>
</html>
