<%@ page language="java" contentType="text/html; charset=UTF-8" 
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Receipt</title>
    <style>
        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh; /* Full height of viewport */
            font-family: Arial, sans-serif;
            background-image: url('image/back_pk02.jpg'); /* Background image */
            background-size: cover; /* Cover the area */
            background-position: center; /* Center the background image */
            background-repeat: no-repeat; /* Prevent repetition of the image */
            margin: 0;
            padding: 0;
        }

        header {
            background-color: rgba(27, 30, 59, 0.8); /* Semi-transparent background */
            color: white;
            padding: 10px 20px;
            text-align: right; /* Aligns nav bar to the right */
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
            padding: 10px 15px; /* Padding for better clickable area */
            color: white;
            text-decoration: none;
            font-weight: bold;
            transition: box-shadow 0.3s; /* Add transition for shadow effect */
        }

        nav ul li a:hover {
            box-shadow: 7 4px 8px rgba(0, 0, 0, 0.3); /* Shadow effect on hover */
            background-color: #616484; /* Background color on hover */
        }

        h2 {
            text-align: center;
            color: #e9dede; /* Heading color */
            margin: 20px 0; /* Margin for spacing */
        }

        table {
            width: 50%;
            margin: 20px auto;
            border-collapse: collapse;
            text-align: left;
            background-color: rgba(27, 30, 59, 0.1); /* Semi-transparent background for the table */
            border-radius: 5px; /* Rounded corners */
            overflow: hidden; /* Ensures rounded corners work */
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1); /* Shadow effect */
        }

        th, td {
            padding: 10px;
            border-bottom: 3px solid #ddd;/* Change this color to your desired border color */
            color: #333; /* Table text color */
            
        }

        th {
            background-color: rgba(255, 255, 255, 0.9); /* Header background color */
             border-top: 1px solid #4CAF50; /* Add top border to the header */
        }
        td{
        	background-color: rgba(255, 255, 255, 0.8); /* Header background color */
        }

        button {
            background-color: #4d66c4; /* Button background color */
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            margin: 10px;
            transition: background-color 0.3s;
        }

        button:hover {
            background-color: #22b9d7; /* Button hover color */
        }

        footer {
            text-align: center;
            padding: 10px 0;
            background-color: #333;
            color: white;
            width: 100%;
            margin-top: auto; /* Push footer to the bottom */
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

<h2>Receipt</h2>

<table>
    <tr>
        <th>ID</th>
        <td>${lastPackage.id}</td>
    </tr>
    <tr>
        <th>Pickup Address</th>
        <td>${lastPackage.pickupAddress}</td>
    </tr>
    <tr>
        <th>Pickup City</th>
        <td>${lastPackage.pickupCity}</td>
    </tr>
    <tr>
        <th>Recipient Name</th>
        <td>${lastPackage.toName}</td>
    </tr>
    <tr>
        <th>Recipient Mobile</th>
        <td>${lastPackage.toMobile}</td>
    </tr>
    <tr>
        <th>Destination Address</th>
        <td>${lastPackage.destinationAddress}</td>
    </tr>
    <tr>
        <th>Weight</th>
        <td>${lastPackage.mass}</td>
    </tr>
</table>

<!-- Buttons moved below the table -->
<div style="text-align: center; margin-top: 20px;">
    <a href="Update.jsp?id=${lastPackage.id}&pickupAddress=${lastPackage.pickupAddress}&pickupCity=${lastPackage.pickupCity}&toName=${lastPackage.toName}&toMobile=${lastPackage.toMobile}&destinationAddress=${lastPackage.destinationAddress}&mass=${lastPackage.mass}">
        <button>Edit Details</button>
    </a>
    <form action="DeleteServlet" method="post" style="display:inline;">
        <input type="hidden" name="id" value="${lastPackage.id}">
        <button>Cancel</button>
    </form>
    <a href="PackageHomePage.jsp">
        <button>Back</button>
    </a>
</div>
<footer>
    <p>&copy; 2024 Online Courier Service. All rights reserved.</p>
</footer>
</body>
</html>
