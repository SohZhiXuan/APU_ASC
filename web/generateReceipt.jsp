<%-- 
    Document   : generateReceipt
    Created on : Apr 2, 2026, 9:33:40 PM
    Author     : Soh
--%>
<%--This page let counter staff enter appointment ID, customer name, service type, amount paid. --%>
<%--The system validates input and shows receipt details --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Generate Receipt</title>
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
            <h1>Generate Receipt</h1>  
        
            <form action="GenerateReceiptServlet" method="post">
                <label>Appointment ID:</label><br> 
                <input type="text" name="appointmentId"><br><br>
                <label>Customer Name:</label><br>
                <input type="text" name="customerName"><br><br>
                <label>Service Type:</label><br>
                <select name="serviceType">
                    <option value="">-- Select Service Type --</option>
                    <option value="Normal Service">Normal Service</option> 
                    <option value="Major Service">Major Service</option> 
                </select><br><br>

                <label>Amount Paid(RM):</label><br>
                <input type="text" name="amountPaid"><br><br>
                <input type="submit" value="Generate Receipt">
                <input type="reset" value="Clear">
            </form>
            <br>
            <a href="counterDashboard.jsp">Back to Dashboard</a>
        </div>
        
    </body>
</html>
