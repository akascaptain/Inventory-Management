<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.akash.RawMaterial.ProcessMaterial" %>
<%@ page import="com.akash.RawMaterial.RawMaterial" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Process Materials</title>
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
        <h1>View Process Materials</h1>
        <%
        List<ProcessMaterial> processMaterials = (List<ProcessMaterial>) request.getAttribute("processMaterialList");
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
                if (processMaterials != null && !processMaterials.isEmpty()) {
                    for (ProcessMaterial material : processMaterials) {
                %>
                <tr>
                    <td><%= material.getProMatId() %></td>
                    <td><%= material.getProMatName() %></td>
                    <td><%= material.getProMatQuantity() %></td>
                    <td><%= material.getProMatUnit() %></td>
                    <td><%= material.getProMatCostPerUnit() %></td>
                    <td><%= (material.getProMatQuantity() == 0) ? "Unavailable" : "Available" %></td>
                    <td>
                        <a href="issPro?Rid=<%=material.getProMatId()%>">Issue</a>
                    </td>
                    <td>
                        <form action="delPro" method="post" style="display:inline;">
                            <input type="hidden" name="ProMatId" value="<%= material.getProMatId() %>">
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
