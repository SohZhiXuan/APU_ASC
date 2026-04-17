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

@WebServlet(name = "PaymentServlet", urlPatterns = {"/PaymentServlet"})
public class PaymentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String appointmentId = request.getParameter("appointmentId");
        String paymentMethod = request.getParameter("paymentMethod");
        String amount = request.getParameter("amount");

        out.println("<html><body>");

        // Validation
        if (appointmentId == null || appointmentId.isEmpty() ||
            paymentMethod == null || paymentMethod.isEmpty() ||
            amount == null || amount.isEmpty()) {

            out.println("<h3 style='color:red;'>All fields are required!</h3>");

        } else {

            try {
                double amt = Double.parseDouble(amount);//convert string type amount into numeric type amount for validation and processing

                out.println("<h3 style='color:green;'>Payment Successful!</h3>");
                out.println("Appointment ID: " + appointmentId + "<br>");
                out.println("Payment Method: " + paymentMethod + "<br>");
                out.println("Amount Paid: RM " + amt + "<br>");
                out.println("Receipt Status: Paid");

            } catch (NumberFormatException e) {//if user enters text
                out.println("<h3 style='color:red;'>Invalid amount! Please enter a number.</h3>");
            }
        }

        out.println("</body></html>");
    }
}