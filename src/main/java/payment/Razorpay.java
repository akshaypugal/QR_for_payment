package payment;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import org.json.JSONObject;

import com.razorpay.Order;
import com.razorpay.RazorpayClient;
import com.razorpay.RazorpayException;


@WebServlet("/Razorpay")
public class Razorpay extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Razorpay() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String key = "rzp_test_Kl7588Yie2yJTV";
        String secret = "6dN9Nqs7M6HPFMlL45AhaTgp";
        Double amt = Double.parseDouble(request.getParameter("amt"));
        
        RazorpayClient client;
		try {
			client = new RazorpayClient(key, secret);
			JSONObject orderRequest = new JSONObject();
			   
	        orderRequest.put("amount", amt*100); 
	        orderRequest.put("currency", "INR");
	        orderRequest.put("receipt", "txn_123456");
	        orderRequest.put("payment_capture", 1);
	        Order order = client.orders.create(orderRequest);

	        
	        request.setAttribute("orderId", order.get("id"));
	        request.setAttribute("amount", order.get("amount"));
	        request.setAttribute("key", key);
		} catch (RazorpayException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
        
        // Create Order Request
        

        // Create order
     
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
