/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "BookAppointmentServlet", urlPatterns = {"/BookAppointmentServlet"})
public class BookAppointmentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String customerId = request.getParameter("customerId");
        String serviceType = request.getParameter("serviceType");
        String appointmentDate = request.getParameter("appointmentDate");
        String appointmentTime = request.getParameter("appointmentTime");
        String vehicleModel = request.getParameter("vehicleModel");
        String vehiclePlateNumber = request.getParameter("vehiclePlateNumber");
        String remarks = request.getParameter("remarks");

        if (customerId == null || customerId.trim().isEmpty()
                || serviceType == null || serviceType.trim().isEmpty()
                || appointmentDate == null || appointmentDate.trim().isEmpty()
                || appointmentTime == null || appointmentTime.trim().isEmpty()
                || vehicleModel == null || vehicleModel.trim().isEmpty()
                || vehiclePlateNumber == null || vehiclePlateNumber.trim().isEmpty()) {

            request.setAttribute("errorMessage", "Please fill in all required fields.");
            request.getRequestDispatcher("bookAppointment.jsp").forward(request, response);
            return;
        }

        // For now, only simulate success
        // Later this is where appointment data will be saved into database
        request.setAttribute("successMessage", "Appointment booked successfully. Status: Pending");
        request.getRequestDispatcher("bookAppointment.jsp").forward(request, response);
    }
}