import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class AiServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String question = request.getParameter("question").toLowerCase();

        String answer = "";

        // Greeting
        if(question.contains("hello") || question.contains("hi") || question.contains("hey")){
            answer = "Hello! I am Cars24x7 assistant. How can I help you today?";
        }

        // Booking
        else if(question.contains("book") || question.contains("booking")){
            answer = "You can book a car by opening the car page and clicking the 'Book Now' button.";
        }

        // Cancel booking
        else if(question.contains("cancel")){
            answer = "You can cancel your booking from your booking details page.";
        }

        // Price
        else if(question.contains("price") || question.contains("rent") || question.contains("cost")){
            answer = "Car rent depends on the model. Prices usually start from ₹1999 per day.";
        }

        // Cars available
        else if(question.contains("cars") || question.contains("available cars")){
            answer = "Cars24x7 offers cars like MG Hector, Ford Endeavour, Jeep Compass, Honda Civic, Hyundai Creta, Tata Nexon and more.";
        }

        // Membership
        else if(question.contains("membership") || question.contains("plan")){
            answer = "Cars24x7 offers three membership plans: Basic, Standard and Premium with different discounts and benefits.";
        }

        // Contact
        else if(question.contains("contact") || question.contains("support")){
            answer = "You can contact Cars24x7 support at +91 88660 39007 or email support@cars24x7.com.";
        }

        // Location
        else if(question.contains("location") || question.contains("address")){
            answer = "Cars24x7 office is located at 104 Landmark, MG Road, Junagadh 362001.";
        }

        // Insurance
        else if(question.contains("insurance")){
            answer = "All Cars24x7 vehicles come with full insurance coverage.";
        }

        // Fuel
        else if(question.contains("fuel") || question.contains("petrol") || question.contains("diesel")){
            answer = "Fuel policy depends on the car. Most cars run on petrol and the user must return the car with the same fuel level.";
        }

        // Default answer
        else{
            answer = "I can help you with car booking, price, membership plans, available cars, contact information and more.";
        }

        response.setContentType("text/plain");
        response.getWriter().write(answer);
    }
}