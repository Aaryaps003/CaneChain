package FarmerModule;

import FarmerModule.FarmerDAO;
import FarmerModule.Farmer;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Dashboard")
public class FarmerDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private FarmerDAO farmerDAO;

    public void init() {
        farmerDAO = new FarmerDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            List<Farmer> listFarmer = farmerDAO.getAllFarmers();
            request.setAttribute("listFarmer", listFarmer);
            request.getRequestDispatcher("farmerDashboard.jsp").forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error retrieving farmers.");
        }
    }
}