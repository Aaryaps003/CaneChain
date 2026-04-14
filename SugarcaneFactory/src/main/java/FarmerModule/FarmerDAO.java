package FarmerModule;



import FarmerModule.Farmer;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class FarmerDAO {
    
	private String jdbcURL = "jdbc:mysql://localhost:3306/advjava?useSSL=false&allowPublicKeyRetrieval=true";
    private String jdbcUsername = "root";
    private String jdbcPassword = "root";

    protected Connection getConnection() {
        Connection connection = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return connection;
    }

    public void insertFarmer(Farmer farmer) throws SQLException {
        String INSERT_FARMER_SQL = "INSERT INTO Farmer" +
            "  (name, aadhaar_no, phone, district, taluka, village, bank_account, ifsc_code, kisan_yojana_eligible, land_area, sugarcane_variety, water_availability, electricity_phase, has_tractor, has_lorry, no_of_workers) VALUES " +
            " (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?);";

        try (Connection connection = getConnection(); 
             PreparedStatement preparedStatement = connection.prepareStatement(INSERT_FARMER_SQL)) {
            
            preparedStatement.setString(1, farmer.getName());
            preparedStatement.setString(2, farmer.getAadhaarNo());
            preparedStatement.setString(3, farmer.getPhone());
            preparedStatement.setString(4, farmer.getDistrict());
            preparedStatement.setString(5, farmer.getTaluka());
            preparedStatement.setString(6, farmer.getVillage());
            preparedStatement.setString(7, farmer.getBankAccount());
            preparedStatement.setString(8, farmer.getIfscCode());
            preparedStatement.setBoolean(9, farmer.isKisanYojanaEligible());
            preparedStatement.setFloat(10, farmer.getLandArea());
            preparedStatement.setString(11, farmer.getSugarcaneVariety());
            preparedStatement.setString(12, farmer.getWaterSource());
            preparedStatement.setString(13, farmer.getElectricityPhase());
            preparedStatement.setBoolean(14, farmer.isHasTractor());
            preparedStatement.setBoolean(15, farmer.isHasLorry());
            preparedStatement.setInt(16, farmer.getNoOfWorkers());

            preparedStatement.executeUpdate();
        }
    }

    public List<Farmer> getAllFarmers() throws SQLException {
        List<Farmer> listFarmer = new ArrayList<>();
        String SELECT_ALL_FARMERS = "SELECT * FROM Farmer ORDER BY registration_date DESC";

        try (Connection connection = getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(SELECT_ALL_FARMERS)) {
            
            ResultSet rs = preparedStatement.executeQuery();

            while (rs.next()) {
                Farmer farmer = new Farmer();
                farmer.setFarmerId(rs.getInt("farmer_id"));
                farmer.setName(rs.getString("name"));
                farmer.setAadhaarNo(rs.getString("aadhaar_no"));
                farmer.setPhone(rs.getString("phone"));
                farmer.setDistrict(rs.getString("district"));
                farmer.setTaluka(rs.getString("taluka"));
                farmer.setVillage(rs.getString("village"));
                farmer.setLandArea(rs.getFloat("land_area"));
                farmer.setSugarcaneVariety(rs.getString("sugarcane_variety"));
                
                listFarmer.add(farmer);
            }
        }
        return listFarmer;
    }
}