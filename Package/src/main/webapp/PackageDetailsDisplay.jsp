<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Delivery History</title>
    <style>
        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            font-family: Arial, sans-serif;
            background-image: url('image/back_pk02.jpg');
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
            padding: 10px 15px;
            color: white;
            text-decoration: none;
            font-weight: bold;
            transition: box-shadow 0.3s;
        }

        nav ul li a:hover {
            box-shadow: 7px 4px 8px rgba(0, 0, 0, 0.3);
            background-color: #616484;
        }

        h2 {
            text-align: center;
            color: #e9dede;
            margin: 20px 0;
        }

        table {
            width: 80%;
            margin: 20px auto;
            border-collapse: collapse;
            text-align: left;
            background-color: rgba(255, 255, 255, 0.8);
            border-radius: 5px;
            overflow: hidden;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        th, td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
            color: #333;
        }

        th {
            background-color: rgba(76, 175, 80, 0.7);
            border-top: 1px solid #4CAF50;
        }

        button {
            background-color: #4d66c4;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            margin: 10px 0; /* Margin for spacing */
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
            margin-top: auto;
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

<h2>Delivery History</h2>

<table>
    <caption>.</caption>
    <tr>
        <th>ID</th>
        <th>Pickup Address</th>
        <th>Pickup City</th>
        <th>To Name</th>
        <th>To Mobile</th>
        <th>Destination Address</th>
        <th>Weight</th>
        <th>Action</th>
    </tr>
    <c:forEach var="packagedetail" items="${allPackage}">
        <tr>
            <td>${packagedetail.id}</td>
            <td>${packagedetail.pickupAddress}</td>
            <td>${packagedetail.pickupCity}</td>
            <td>${packagedetail.toName}</td>
            <td>${packagedetail.toMobile}</td>
            <td>${packagedetail.destinationAddress}</td>
            <td>${packagedetail.mass}</td>
            <td>
                <form action="DeleteServlet" method="post" style="display:inline;">
                    <input type="hidden" name="id" value="${packagedetail.id}">
                    <button type="submit">Delete</button>
                </form>
            </td>
        </tr>
    </c:forEach>
</table>

<!-- Back button --> -->
<div style="margin-left: 170px; margin-top: 2px;">
    <button onclick="location.href='PackageHomePage.jsp'">Back</button>
</div>

<footer>
    <p>&copy; 2024 RideMe. All rights reserved.</p>
</footer>
</body>
</html>
