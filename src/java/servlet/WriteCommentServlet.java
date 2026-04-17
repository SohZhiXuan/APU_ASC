/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(name = "WriteCommentServlet", urlPatterns = {"/WriteCommentServlet"})
public class WriteCommentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String appointmentId = request.getParameter("appointmentId");
        String comment = request.getParameter("comment");

        out.println("<html><body>");

        // Validation
        //comment.trim().isEmpty() = removes spaces(check user vomment without space is empty or not
        if (appointmentId == null || appointmentId.isEmpty() ||
            comment == null || comment.trim().isEmpty()) {

            out.println("<h3 style='color:red;'>All fields are required!</h3>");

        } else {

            out.println("<h3 style='color:green;'>Comment submitted successfully!</h3>");
            out.println("Appointment ID: " + appointmentId + "<br>");
            out.println("Comment: " + comment + "<br>");

        }
        
        out.println("<br><a href='writeComment.jsp'>Back to Write Comment</a>");
        out.println("<br><a href='customerDashboard.jsp'>Back to Dashboard</a>");
        out.println("</body></html>");
    }
}