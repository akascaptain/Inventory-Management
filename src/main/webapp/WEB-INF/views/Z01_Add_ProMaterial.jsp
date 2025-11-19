<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Process Material</title>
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
            width: 40%;
            margin: 100px auto;
            padding: 20px;
            background-color: rgba(255, 255, 255, 0.9);
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.2);
            border-radius: 8px;
        }
        h1 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }
        form {
            display: flex;
            flex-direction: column;
        }
        label {
            margin: 10px 0 5px;
            font-weight: bold;
        }
        input[type="text"], input[type="number"], select {
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 4px;
            width: 100%;
            box-sizing: border-box;
            font-size: 16px;
        }
        input[type="submit"] {
            padding: 10px;
            background-color: #007BFF;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s;
        }
        input[type="submit"]:hover {
            background-color: #0056b3;
        }
        .input-container {
            display: flex;
            flex-direction: column;
            margin-bottom: 20px;
        }
        .input-container label {
            margin-bottom: 5px;
        }
        .input-container input,
        .input-container select {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 16px;
            width: 100%;
            box-sizing: border-box;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Add Process Material</h1>
        <form action="ADD_NewProcessMaterial" method="post">
            <label for="id">Enter ID:</label>
            <input type="text" id="id" name="ProMatId" required>

            <label for="name">Enter Material Name:</label>
            <input type="text" id="name" name="ProMatName" required>

            <label for="quantity">Enter Quantity:</label>
            <input type="number" id="quantity" name="ProMatQuantity" required>

            <label for="unit">Select Unit:</label>
            <select id="unit" name="ProMatUnit" required>
                <option value="pcs">pcs</option>
                <option value="grams">gm</option>
                <option value="litre">litre</option>
                <option value="kg">kg</option>
            </select>

            <label for="costPerUnit">Enter Cost Per Unit:</label>
            <input type="number" id="costPerUnit" name="ProMatCostPerUnit" step="0.01" required>

            <input type="submit" value="Add Material">
        </form>
    </div>
</body>
</html>
