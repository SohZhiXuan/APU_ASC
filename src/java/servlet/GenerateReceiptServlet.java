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

/**
 *
 * @author Soh
 */
@WebServlet(name = "GenerateReceiptServlet", urlPatterns = {"/GenerateReceiptServlet"})
public class GenerateReceiptServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        String appointmentId = request.getParameter("appointmentId");
        String customerName = request.getParameter("customerName");
        String serviceType = request.getParameter("serviceType");
        String amountPaid = request.getParameter("amountPaid");
        
        out.println("<html><body>");
        out.println("<h2>Customer Receipt</h2>");
        
        //if valid, show receipt information
        //if invalid, show error message
        if(appointmentId == null || appointmentId.trim().isEmpty() || customerName == null || customerName.trim().isEmpty()
                || serviceType == null || serviceType.trim().isEmpty() || amountPaid == null || amountPaid.trim().isEmpty())
        {
            out.println("<h3 style='color:red;'>All fields are required!</h3>");
        }else{
            try{
                //Convert amountPaid from string to double
                double amount = Double.parseDouble(amountPaid);
                out.println("<h3 style='color:green;'>Receipt generated successfully!</h3>");
                out.println("Appointment ID: " + appointmentId + "<br>");
                out.println("Customer Name: " + customerName + "<br>");
                out.println("Service Type: " + serviceType + "<br>");
                out.println("Amount Paid: RM " + amount + "<br>");
                out.println("Payment Status: Paid<br>");
            }catch (NumberFormatException e){
                out.println("<h3 style='color:red;'>Invalid amount! Please enter a valid number.</h3>");
            }
        }
        out.println("<br><a href='generateReceipt.jsp'>Back to Generate Receipt</a>");
        out.println("</body></html>");
        
    }

}
