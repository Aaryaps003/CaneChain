package WeightandRecipt;


 
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.Timestamp;
import java.util.UUID;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/WeighbridgeServlet")
public class WeighbridgeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int farmerId = Integer.parseInt(request.getParameter("farmerId"));
            String vehicleNo = request.getParameter("vehicleNo").toUpperCase();
            double grossWeight = Double.parseDouble(request.getParameter("grossWeight"));
            double vehicleWeight = Double.parseDouble(request.getParameter("vehicleWeight"));

            // Validation: Gross weight must be > empty vehicle weight
            if (grossWeight <= vehicleWeight) {
                response.sendRedirect("weighbridgeForm.jsp?error=invalid_weight");
                return;
            }

            double netWeight = grossWeight - vehicleWeight;

            // Generate Receipt Number
            String receiptNo = "REC-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
            Timestamp currentTime = new Timestamp(System.currentTimeMillis());

            WeighbridgeReceipt receipt = new WeighbridgeReceipt(receiptNo, farmerId, vehicleNo, grossWeight, vehicleWeight, netWeight);
            receipt.setWeightDate(currentTime);

            // Save to DB
            saveToDatabase(receipt);

            // Forward data to receipt page
            request.setAttribute("receiptData", receipt);
            request.getRequestDispatcher("receipt.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect("weighbridgeForm.jsp?error=missing_fields");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("weighbridgeForm.jsp?error=db_error");
        }
    }

    private void saveToDatabase(WeighbridgeReceipt receipt) throws Exception {
        String url = "jdbc:mysql://localhost:3306/advjava?useSSL=false&allowPublicKeyRetrieval=true";
        String sql = "INSERT INTO Weighbridge (receipt_no, farmer_id, vehicle_no, gross_weight, vehicle_weight, net_weight, weight_date) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection conn = DriverManager.getConnection(url, "root", "root");
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, receipt.getReceiptNo());
            ps.setInt(2, receipt.getFarmerId());
            ps.setString(3, receipt.getVehicleNo());
            ps.setDouble(4, receipt.getGrossWeight());
            ps.setDouble(5, receipt.getVehicleWeight());
            ps.setDouble(6, receipt.getNetWeight());
            ps.setTimestamp(7, receipt.getWeightDate());
            
            ps.executeUpdate();
        }
    }
}