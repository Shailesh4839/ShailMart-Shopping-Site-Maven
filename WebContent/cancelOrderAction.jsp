<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.shailmart.service.OrderService, 
                 com.shailmart.service.impl.OrderServiceImpl, 
                 com.shailmart.beans.OrderDetails, 
                 com.shailmart.utility.MailMessage" %>
<%
    // Retrieve orderId from request parameters
    String orderId = request.getParameter("orderId");

   // Retrieve other details from form or session if needed
   String accountNumber = request.getParameter("accountNumber"); 
   String bank = request.getParameter("bank"); 
   String ifscCode = request.getParameter("ifscCode");

   OrderService orderService = new OrderServiceImpl();
   OrderDetails orderDetails = orderService.getOrderDetailsById(orderId);

   String message;
   if (orderDetails != null) {
        try {
            // Convert amount from String to double
            double refundAmount = Double.parseDouble(orderDetails.getAmount());
           // boolean isCancelled = orderService.cancelOrder(orderId, accountNumber, bank, ifscCode); ye line change kiya
           
           String userEmail = (String) session.getAttribute("username");  // This line added 
           String userName = (String) session.getAttribute("name");      // This line added 

           boolean isCancelled = orderService.cancelOrder(orderId, accountNumber, bank, ifscCode, userEmail, userName);

            if (isCancelled) {
                // Send email notification
                String userEmail1 = (String) session.getAttribute("username"); // userEmail name change
                MailMessage.orderCancelled(userEmail, orderDetails.getProdName(), orderId, refundAmount);
                message = "Your refund request has been received. It will be processed shortly.";
            } else {
                message = "Failed to cancel the order. Please try again.";
            }
        } catch (NumberFormatException e) {
            message = "Error processing the refund amount. Please contact support.";
        }
    } else {
        message = "Order not found.";
    }

    // Set the message attribute and forward to a confirmation page
    request.setAttribute("message", message);
    request.getRequestDispatcher("orderCancelConfirmation.jsp").forward(request, response);
%>