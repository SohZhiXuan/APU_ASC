<%-- 
    Document   : searchCustomer
    Created on : Apr 2, 2026, 10:47:08 AM
    Author     : Soh
--%>
<%--This page is the UI page that counter staff would view when he wants to search customer to check if the customer exist using customer ID or customer name--%>
<%--User types input and sends it to SearchCustomerServlet--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Search Customer</title>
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
            <h1>Search Customer</h1>
            <form action="SearchCustomerServlet" method="post">
                <label>Enter Customer ID or Name:</label><br><%--line break--%>
                <input type="text" name="searchKeyword"><br><br><%--input send to servlet--%>
                <input type="submit" value="Search">
                <input type="reset" value="Clear">
            </form>
        </div>
        <br>
        <a href="counterDashboard.jsp">Back to Dashboard</a>
    </body>
</html>
