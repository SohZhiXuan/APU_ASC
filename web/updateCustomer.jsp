<%-- 
    Document   : updateCustomer
    Created on : Apr 2, 2026, 1:21:58 PM
    Author     : Soh
--%>
<%--This page is update customer page. It would collect customerID, customerName, phoneNumber, and email from counter staff. --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Customer Info</title>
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
            <h1>Update Customer Info</h1>
            <%--When user submit, all customer data is sent to updateCustomerServlet --%>
            <form action="UpdateCustomerServlet" method="post">
                <label>Customer ID:</label><br>
                <input type="text" name="customerId"><br><br>
                <label>New Customer Name:</label><br>
                <input type="text" name="customerName"><br><br> 
                <label>New Phone Number:</label><br>
                <input type="text" name="phoneNumber"><br><br> 
                <label>New Email:</label><br>
                <input type="text" name="email"><br><br> 

                <input type="submit" value="Update"> 
                <input type="reset" value="Clear">
            </form>
            <br>
            <a href="counterDashboard.jsp">Back to Dashboard</a>
        </div>

    </body>
</html>
