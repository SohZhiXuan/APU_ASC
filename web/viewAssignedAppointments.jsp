<%-- 
    Document   : viewAssignedAppointments
    Created on : Mar 30, 2026, 3:21:43 PM
    Author     : Soh
--%>
<%--This page let technician to view the appointments that assign to them--%>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>View Assigned Appointments</title>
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
        <h1>Assigned Appointments</h1>

        <table border="1">
            <tr>
                <th>Appointment ID</th>
                <th>Service Type</th>
                <th>Date</th>
                <th>Time</th>
                <th>Status</th>
                <th>Remarks</th>
            </tr>

        <%
            String[][] appointments = {
                {"A001", "Normal Service", "2026-03-30", "10:00 AM", "Assigned", "Engine check"},
                {"A002", "Major Service", "2026-03-31", "2:00 PM", "Assigned", "Brake inspection"}
            };

            for (int i = 0; i < appointments.length; i++) {
        %>
            <tr>
                <td><%= appointments[i][0] %></td>
                <td><%= appointments[i][1] %></td>
                <td><%= appointments[i][2] %></td>
                <td><%= appointments[i][3] %></td>
                <td style="color:orange;"><%= appointments[i][4] %></td>
                <td><%= appointments[i][5] %></td>
            </tr>
        <%
            }
        %>

        </table>
        <%--orange color to represent the assigned appointment are still pending work--%>
    </div>

</body>
</html>