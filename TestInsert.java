import java.sql.*;
import hotel.util.DBConnection;

public class TestInsert {
    public static void main(String[] args) {
        String sql = "INSERT INTO bookings (booking_number,guest_id,room_id,user_id,check_in_date,check_out_date,total_nights,total_amount,advance_payment,remaining_amount,status,special_requests) VALUES (?,?,?,?,?,?,?,?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, "TEST_REF"); 
            ps.setInt(2, 2); // guest_id
            ps.setInt(3, 1); // room_id
            ps.setInt(4, 1); // user_id
            ps.setDate(5, new java.sql.Date(System.currentTimeMillis()));
            ps.setDate(6, new java.sql.Date(System.currentTimeMillis() + 86400000L));
            ps.setInt(7, 1); 
            ps.setDouble(8, 1000.0); 
            ps.setDouble(9, 100.0);
            ps.setDouble(10, 900.0);
            ps.setString(11, "Confirmed"); 
            ps.setString(12, "None");
            ps.executeUpdate();
            System.out.println("Insert successful!");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
