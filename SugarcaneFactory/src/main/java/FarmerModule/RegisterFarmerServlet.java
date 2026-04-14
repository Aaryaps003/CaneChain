package FarmerModule;



import FarmerModule.FarmerDAO;
import FarmerModule.Farmer;

import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/RegisterFarmerServlet")
public class RegisterFarmerServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private FarmerDAO farmerDAO;

    public void init() {
        farmerDAO = new FarmerDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");

        try {
            String name = request.getParameter("name");
            String aadhaarNo = request.getParameter("aadhaarNo");
            String phone = request.getParameter("phone");
            String district = request.getParameter("district");
            String taluka = request.getParameter("taluka");
            String village = request.getParameter("village");
            String bankAccount = request.getParameter("bankAccount");
            String ifscCode = request.getParameter("ifscCode");
            String sugarcaneVariety = request.getParameter("caneVariety");
            String waterSource = request.getParameter("waterSource");
            String electricityPhase = request.getParameter("electricity");

            boolean kisanYojana = request.getParameter("kisanYojana") != null;
            float landArea = Float.parseFloat(request.getParameter("landArea"));
            boolean hasTractor = request.getParameter("hasTractor") != null;
            boolean hasLorry = request.getParameter("hasLorry") != null;
            
            int workers = 0;
            String workersStr = request.getParameter("workers");
            if (workersStr != null && !workersStr.isEmpty()) {
                workers = Integer.parseInt(workersStr);
            }

            Farmer newFarmer = new Farmer(name, aadhaarNo, phone, district, taluka, village, 
                                          bankAccount, ifscCode, kisanYojana, landArea, 
                                          sugarcaneVariety, waterSource, electricityPhase, 
                                          hasTractor, hasLorry, workers);

            farmerDAO.insertFarmer(newFarmer);
            response.sendRedirect("registerFarmer.jsp?status=success");

        } catch (SQLException e) {
            e.printStackTrace();
            if(e.getErrorCode() == 1062) { 
                response.sendRedirect("registerFarmer.jsp?status=duplicate_aadhaar");
            } else {
                response.sendRedirect("registerFarmer.jsp?status=db_error");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("registerFarmer.jsp?status=error");
        }
    }
}