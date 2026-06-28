@WebServlet("/BookCarServlet")
public class BookCarServlet extends HttpServlet {

  protected void doPost(HttpServletRequest req, HttpServletResponse res)
      throws ServletException, IOException {

    int carId = Integer.parseInt(req.getParameter("carId"));
    int price = Integer.parseInt(req.getParameter("price"));
    int days = Integer.parseInt(req.getParameter("days"));

    String name = req.getParameter("name");
    String mobile = req.getParameter("mobile");
    String startDate = req.getParameter("startDate");

    int totalPrice = price * days;

    try {
      Class.forName("com.mysql.cj.jdbc.Driver");
      Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/cars24x7", "root", "password");

      PreparedStatement ps = con.prepareStatement(
        "INSERT INTO booking(car_id, customer_name, mobile, start_date, days, total_price) VALUES (?,?,?,?,?,?)");

      ps.setInt(1, carId);
      ps.setString(2, name);
      ps.setString(3, mobile);
      ps.setDate(4, Date.valueOf(startDate));
      ps.setInt(5, days);
      ps.setInt(6, totalPrice);

      ps.executeUpdate();

      res.sendRedirect("bookingSuccess.jsp");

    } catch (Exception e) {
      e.printStackTrace();
    }
  }
}
