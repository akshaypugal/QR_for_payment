package payment;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.net.URLEncoder;

@WebServlet("/Payment")
public class Payment extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public Payment() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String amount = request.getParameter("amount");

        if (amount == null || amount.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Amount is required");
            return;
        }

 
        String upiId = "7039531582@axl"; 
        String name = "Akshy";
        String currency = "INR";

        String upiUri = "upi://pay?pa=" + upiId +
                        "&pn=" + URLEncoder.encode(name, "UTF-8") +
                        "&am=" + amount +
                        "&cu=" + currency;

        
        String qrApi = "https://api.qrserver.com/v1/create-qr-code/?size=250x250&data=" + URLEncoder.encode(upiUri, "UTF-8");
        response.sendRedirect(qrApi);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
