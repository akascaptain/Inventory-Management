     <!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Issue Raw Material</title>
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
        <h1>Issue Raw Material</h1>
        <form action="issraw" method="post">
            <div class="input-container">
                <label for="iId">Raw Materials Issued ID:</label>
                <input type="text" id="iId" name="iId" placeholder="Enter Issued raw material ID" required>
            </div>
            <div class="input-container">
                <label for="rawId">Raw ID:</label>
                <input type="text" id="rawId" name="rawId" placeholder="Enter raw material ID" required>
            </div>
            <div class="input-container">
                <label for="iRawName">Raw Name:</label>
                <input type="text" id="iRawName" name="iRawName" placeholder="Enter raw material name" required>
            </div>
            <div class="input-container">
                <label for="iRawUserName">Issuer Name:</label>
                <input type="text" id="iRawUserName" name="iRawUserName" placeholder="Enter issuer's name" required>
            </div>
            <div class="input-container">
                <label for="iRawquantity">Quantity:</label>
                <input type="number" id="iRawquantity" name="iRawquantity" placeholder="Enter quantity" required>
            </div>
            <div class="input-container">
                <label for="iRawDate">Issue Date:</label>
                <input type="date" id="iRawDate" name="iRawDate" required>
            </div>
            <div class="input-container">
                <label for="iRawTime">Issue Time:</label>
                <input type="time" id="iRawTime" name="iRawTime" required>
            </div>
            <input type="submit" value="Issue Material">
        </form>
    </div>
</body>
</html>
