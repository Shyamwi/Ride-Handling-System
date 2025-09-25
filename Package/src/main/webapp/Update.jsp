<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Change Shipping Details</title>
    <style>
        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            font-family: Arial, sans-serif;
            background-image: url('image/back_pk02.jpg'); /* Background image for the body */
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            margin: 0;
            padding: 0;
        }

        header {
            background-color: rgba(27, 30, 59, 0.8);
            color: white;
            padding: 10px 20px;
            text-align: right;
        }

        nav ul {
            list-style-type: none;
            padding: 0;
            display: inline-block;
        }

        nav ul li {
            display: inline;
            margin: 0 15px;
        }

        nav ul li a {
            color: white;
            text-decoration: none;
            font-weight: bold;
            transition: box-shadow 0.3s;
            padding: 10px 15px;
        }

        nav ul li a:hover {
            box-shadow: 7 4px 8px rgba(0, 0, 0, 0.3);
            background-color: #616484;
        }

        main {
            flex: 1;
            padding: 50px;
            background-color: rgba(27, 30, 59, 0.6);
            max-width: 800px;
            margin: 20px auto;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h2 {
            color: #e9dede;
            text-align: center;
        }

        label {
            margin-top: 10px;
            display: block;
            color: #e9dede;
        }

        input {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 3px;
        }

        button {
            margin-top: 20px;
            padding: 10px;
            background-color: #4d66c4;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        button:hover {
            background-color: #22b9d7;
        }

        footer {
            text-align: center;
            padding: 10px 0;
            background-color: #333;
            color: white;
            width: 100%;
        }
    </style>
</head>
<body>
<header>
    <nav>
        <ul>
            <li><a href="index.jsp">Home</a></li>
            <li><a href="ride.jsp">Ride</a></li>
            <li><a href="food.jsp">Drive</a></li>
            <li><a href="food.jsp">About Us</a></li>
            <li><a href="food.jsp">Logout</a></li>
        </ul>
    </nav>
</header>

<main>
    <h2>Change Your Shipping Details</h2>
    <%
        // Retrieve parameters from the request
        String id = request.getParameter("id");
        String pickupAddress = request.getParameter("pickupAddress");
        String pickupCity = request.getParameter("pickupCity");
        String toName = request.getParameter("toName");
        String toMobile = request.getParameter("toMobile");
        String destinationAddress = request.getParameter("destinationAddress");
        String mass = request.getParameter("mass");
    %>
    <form action="UpdateServlet" method="POST">
        <label for="id">ID:</label>
        <input type="text" id="id" name="id" value="<%=id != null ? id : ""%>" readonly>

        <label for="pickup-address">Pickup Address:</label>
        <input type="text" id="pickup-address" name="pickupAddress" value="<%=pickupAddress != null ? pickupAddress : ""%>" required>

        <label for="pickup-city">Pickup City:</label>
        <input type="text" id="pickup-city" name="pickupCity" value="<%=pickupCity != null ? pickupCity : ""%>" required>

        <label for="to-name">To Name:</label>
        <input type="text" id="to-name" name="toName" value="<%=toName != null ? toName : ""%>" required>

        <label for="to-mobile">To Mobile Number:</label>
        <input type="tel" id="to-mobile" name="toMobile" value="<%=toMobile != null ? toMobile : ""%>" required pattern="[0-9]{10}" title="Please enter a valid 10-digit mobile number.">

        <label for="destination-address">Destination Address:</label>
        <input type="text" id="destination-address" name="destinationAddress" value="<%=destinationAddress != null ? destinationAddress : ""%>" required>

        <label for="weight">Weight (kg):</label>
        <input type="number" id="weight" name="mass" value="<%=mass != null ? mass : ""%>" required min="0" step="0.01">

        <button type="submit">Save</button>
    </form>
</main>

<footer>
    <p>&copy; 2024 RideMe. All rights reserved.</p>
</footer>
</body>
</html>
