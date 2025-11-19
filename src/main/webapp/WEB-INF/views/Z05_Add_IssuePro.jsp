<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Issue Process Material</title>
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
        input[type="text"], input[type="number"], input[type="date"], input[type="time"], select {
            padding: 10px;
            margin-bottom: 10px;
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
            margin-bottom: 10px;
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
        <h1>Issue Processed Material</h1>
        <form action="isspro" method="post">
            <div class="input-container">
                <label for="pId">Processed Materials Issued ID:</label>
                <input type="text" id="pId" name="pId" placeholder="Enter Issued processed material ID" required>
            </div>
            <div class="input-container">
                <label for="pProId">Processed ID:</label>
                <input type="text" id="pProId" name="pProId" placeholder="Enter processed material ID" required>
            </div>
            <div class="input-container">
                <label for="pProName">Processed Name:</label>
                <input type="text" id="pProName" name="pProName" placeholder="Enter processed material name" required>
            </div>
            <div class="input-container">
                <label for="pProUserName">Issuer Name:</label>
                <input type="text" id="pProUserName" name="pProUserName" placeholder="Enter issuer's name" required>
            </div>
            <div class="input-container">
                <label for="pProquantity">Quantity:</label>
                <input type="number" id="pProquantity" name="pProquantity" placeholder="Enter quantity" required>
            </div>
            <div class="input-container">
                <label for="pProDate">Issue Date:</label>
                <input type="date" id="pProDate" name="pProDate" required>
            </div>
            <div class="input-container">
                <label for="pProTime">Issue Time:</label>
                <input type="time" id="pProTime" name="pProTime" required>
            </div>
            <input type="submit" value="Issue Material">
        </form>
    </div>
</body>
</html>
