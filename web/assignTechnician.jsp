<%-- 
    Document   : assignTechnician.jsp
    Created on : Mar 29, 2026, 9:17:28 PM
    Author     : Soh
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Assign Technician</title>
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
        <h1>Assign Technician</h1>

        <form action="AssignTechnicianServlet" method="post">
        <%--connect to servlet--%>
        <%--When the user submits the form, the selected appointment ID is sent to the AssignTechnicianServlet using POST method--%>

            <!-- Select Appointment -->
            <label>Appointment:</label><br>
            <select name="appointmentId"> 
                <%--create a dropdown list--%>
                <option value="">-- Select Appointment --</option>
                <%--2D Array to represent data for the appointment ID, service type--%>
                <%
            String[][] appointments = {
                {"A001", "Normal Service"},
                {"A002", "Major Service"}
            };

            for (int i = 0; i < appointments.length; i++) {//generate dropdown options
        %>
            <option value="<%= appointments[i][0] %>">
                <%= appointments[i][0] %> - <%= appointments[i][1] %>
            </option>
        <%
            }
        %>
            <%--User selects an appointment and the selected appointment will be sent to servlet--%>
            </select><br><br>

            <!-- Select Technician -->
            <label>Technician:</label><br>
            <select name="technicianName">
                <option value="">-- Select Technician --</option>
                <option value="John">John</option>
                <option value="Mike">Mike</option>
            </select><br><br>

            <input type="submit" value="Assign">
            <input type="reset" value="Cancel">

        </form>
    </div>


</body>
</html>
