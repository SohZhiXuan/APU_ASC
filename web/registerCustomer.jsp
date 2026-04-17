<%-- 
    Document   : registerCustomer
    Created on : Mar 29, 2026, 2:58:13 PM
    Author     : Soh
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register Customer</title>
    <style>
        body { font-family: Arial; background-color: #f4f6f9; }

        .container {
            width: 70%;
            margin: 40px auto;
            background: white;
            padding: 20px;
        }

        h1 { text-align: center; }

        td { padding: 10px; }

        input[type="text"],
        input[type="password"],
        input[type="email"] {
            width: 100%;
            padding: 8px;
            margin: 5px 0;
        }

        input[type="submit"],
        input[type="reset"] {
            background-color: #2d89ef;
            color: white;
            border: none;
            padding: 8px 15px;
            margin-top: 10px;
            cursor: pointer;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th {
            background-color: #2d89ef;
            color: white;
        }

        th, td {
            border: 1px solid #ccc;
            text-align: center;
            padding: 10px;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        a {
            display: block;
            margin-top: 20px;
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="container">
            <h1>Register Customer</h1>

        <form action="RegisterCustomerServlet" method="post">
            <label>Customer Name:</label>
            <input type="text" name="customerName" required>
            <br><br>

            <label>Password:</label>
            <input type="password" name="password" required>
            <br><br>

            <label>Reconfirm Password:</label>
            <input type="password" name="confirmPassword" required>
            <br><br>

            <label>Gender:</label>
            <input type="radio" name="gender" value="Male" required> Male
            <input type="radio" name="gender" value="Female" required> Female
            <br><br>

            <label>Phone Number:</label>
            <input type="text" name="phoneNumber" required>
            <br><br>

            <label>IC Number:</label>
            <input type="text" name="icNumber" required>
            <br><br>

            <label>Email:</label>
            <input type="email" name="email" required>
            <br><br>

            <label>Address:</label>
            <textarea name="address" required></textarea>
            <br><br>

            <input type="submit" value="Register">
            <input type="reset" value="Cancel">
        </form>

        <br>

        <p style="color:red;">
            ${errorMessage}
        </p>

        <p style="color:green;">
            ${successMessage}
        </p>
        
        <br>
        <a href="counterDashboard.jsp">Back to Dashboard</a>
    </div>

</body>
</html>
