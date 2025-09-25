<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shipping Information</title>
    <style>
        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            font-family: Arial, sans-serif;
            background-image: url('image/back_pk02.jpg'); /* Background image for entire body */
            background-size: cover; /* Cover the entire area */
            background-position: center; /* Center the background image */
            background-repeat: no-repeat; /* Prevent repetition of the image */
            margin: 0;
            padding: 0;
        }

        header {
            background-color: rgba(27, 30, 59, 0.8); /* Semi-transparent background for better readability */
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

        main {
            flex: 1; /* Allow main to grow and take available space */
            padding: 50px;
            background-color: rgba(27, 30, 59, 0.6); /* Semi-transparent background for readability */
            max-width: 800px;
            margin: 20px auto;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h1, h2 {
            color: #e9dede;
        }
        
        h1 {
            text-align: center;
        }

        label {
            margin-top: 10px;
            display: block;
            color: #e9dede; /* Label color */
        }

        input {
		    width: 100%;
		    padding: 8px;
		    margin-top: 5px;
		    border: 1px solid #ccc;
		    border-radius: 3px;
		    background-color: rgba(255, 255, 255, 0.9); /* Change this to your desired color */
		    color: #000000; /* Optional: Change the text color for better contrast */
        }

        button {
            margin-top: 20px;
            padding: 10px;
            background-color: #4d66c4; /* Button background color */
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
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
        }
    </style>
    <script>
        function calculateDeliveryCharge() {
            const weight = parseFloat(document.getElementById("weight").value);
            let charge = 0;
            const chargeDisplay = document.getElementById("chargeDisplay");

            if (weight <= 0) {
                chargeDisplay.innerText = "Weight must be greater than zero.";
                return;
            }

            if (weight <= 1) {
                charge = 100; // Charge for first 1 kg
            } else {
                charge = 100; // Initial charge for the first kg
                const additionalWeight = weight - 1; // Weight over the first kg
                const additionalUnits = Math.ceil(additionalWeight / 0.5); // Additional 500g units
                charge += additionalUnits * 50; // Rs 50 for each additional 500g
            }

            chargeDisplay.innerText = "The delivery charge for " + weight + " kg is Rs " + charge;
        }
    </script>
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
        <h1>Shipping Information</h1>
        <form action="insertServlet" method="post">
            <label for="pickup-address">Pickup Address:</label>
            <input type="text" id="pickup-address" name="pickupAddress" required>

            <label for="pickup-city">Pickup City:</label>
            <input type="text" id="pickup-city" name="pickupCity" required>

            <label for="to-name">To Name:</label>
            <input type="text" id="to-name" name="toName" required>

            <label for="to-mobile">To Mobile Number:</label>
            <input type="tel" id="to-mobile" name="toMobile" required pattern="[0-9]{10}" title="Please enter a valid 10-digit mobile number.">

            <label for="destination-address">Destination Address:</label>
            <input type="text" id="destination-address" name="destinationAddress" required>

            <label for="weight">Weight (kg):</label>
            <input type="number" id="weight" name="mass" required min="0" step="0.01" oninput="calculateDeliveryCharge()">
            
            <p id="chargeDisplay" style="color: #e9dede;"></p> <!-- Display the delivery charge here -->

            <button type="submit">Submit</button> 
        </form>
    </main>

    <footer>
        <p>&copy; 2024 RideMe. All rights reserved.</p>
    </footer>
</body>
</html>
