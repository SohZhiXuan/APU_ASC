<%-- 
    Document   : bookAppointment.jsp
    Created on : Mar 29, 2026, 8:54:46 PM
    Author     : Soh
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Appointment</title>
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
        <h1>Book Appointment</h1>

        <form action="BookAppointmentServlet" method="post">
            <label>Customer ID:</label>
            <input type="text" name="customerId" required>
            <br><br>

            <label>Service Type:</label>
            <select name="serviceType" required>
                <option value="">-- Select Service Type --</option>
                <option value="Normal Service">Normal Service</option>
                <option value="Major Service">Major Service</option>
            </select>
            <br><br>

            <label>Appointment Date:</label>
            <input type="date" name="appointmentDate" required>
            <br><br>

            <label>Appointment Time:</label>
            <input type="time" name="appointmentTime" required>
            <br><br>

            <label>Vehicle Model:</label>
            <input type="text" name="vehicleModel" required>
            <br><br>

            <label>Vehicle Plate Number:</label>
            <input type="text" name="vehiclePlateNumber" required>
            <br><br>

            <label>Remarks:</label>
            <textarea name="remarks"></textarea>
            <br><br>

            <input type="submit" value="Book Appointment">
            <input type="reset" value="Cancel">
        </form>

        <br>

        <p style="color:red;">
            ${errorMessage}
        </p>

        <p style="color:green;">
            ${successMessage}
        </p>
    </div>
    
</body>
</html>
