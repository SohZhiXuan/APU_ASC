<%-- 
    Document   : payment
    Created on : Mar 30, 2026, 2:18:22 PM
    Author     : Soh
--%>
<%--This page is counter staff make the payment for customer(payment method, service, pay amount)--%>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Payment</title>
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
        <h1>Payment</h1>

        <form action="PaymentServlet" method="post">

            <!-- Select Appointment -->
            <label>Appointment:</label><br>
            <select name="appointmentId">
                <option value="">-- Select Appointment --</option>

                <%
                    String[][] appointments = {
                        {"A001", "Normal Service"},
                        {"A002", "Major Service"}
                    };

                    for (int i = 0; i < appointments.length; i++) {
                %>
                    <option value="<%= appointments[i][0] %>">
                        <%= appointments[i][0] %> - <%= appointments[i][1] %>
                    </option>
                <%
                    }
                %>
            </select><br><br>

            <!-- Payment Method -->
            <label>Payment Method:</label><br>
            <select name="paymentMethod">
                <option value="">-- Select Method --</option>
                <option value="Cash">Cash</option>
                <option value="Card">Card</option>
            </select><br><br>

            <!-- Amount -->
            <label>Amount (RM):</label><br>
            <input type="text" name="amount"><br><br>

            <input type="submit" value="Pay">
            <input type="reset" value="Cancel">

        </form>
        <br>
        <a href="counterDashboard.jsp">Back to Dashboard</a>
    </div>

</body>
</html>
