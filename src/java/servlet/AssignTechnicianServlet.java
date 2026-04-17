/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import static java.lang.System.out;
import java.sql.Connection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(name = "AssignTechnicianServlet", urlPatterns = {"/AssignTechnicianServlet"})
public class AssignTechnicianServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Connection conn = null;

        try {
            conn = DBConnection.getConnection();

            if (conn != null) {
                out.println("<h3 style='color:green;'>Database connected successfully!</h3>");
            } else {
                out.println("<h3 style='color:red;'>Database connection failed!</h3>");
            }

        } catch (Exception e) {
            out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        }
        
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String appointmentId = request.getParameter("appointmentId");
        String technicianName = request.getParameter("technicianName");

        out.println("<html><body>");

        // Validation
        if (appointmentId == null || appointmentId.isEmpty() ||
            technicianName == null || technicianName.isEmpty()) {

            out.println("<h3 style='color:red;'>Please select both appointment and technician!</h3>");

        } else {

            // Simulate assignment
            out.println("<h3 style='color:green;'>Technician assigned successfully!</h3>");
            out.println("Appointment ID: " + appointmentId + "<br>");
            out.println("Technician: " + technicianName + "<br>");
            out.println("Status: Assigned");

        }

        out.println("</body></html>");
    }
}