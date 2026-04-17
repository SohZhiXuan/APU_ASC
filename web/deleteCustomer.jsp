<%-- 
    Document   : deleteCustomer
    Created on : Apr 2, 2026, 9:05:27 PM
    Author     : Soh
--%>
<%--This page is the page that counter staff enter customer ID and delete the customer from the database --%>
<%--System validates input and show deletion success message --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Customer</title>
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
            <h1>Delete Customer</h1>
        
            <form action="DeleteCustomerServlet" method="post">
                <label>Customer ID:</label><br>
                <input type="text" name="customerId"><br><br>
                <input type="submit" value="Delete">
                <input type="reset" value="Clear">
            </form>
            <br>
            <a href="counterDashboard.jsp">Back to Dashboard</a>
        </div>
    </body>
</html>
