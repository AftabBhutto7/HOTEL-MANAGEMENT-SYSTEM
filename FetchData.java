import java.sql.*;
import hotel.util.DBConnection;

public class FetchData {
    public static void main(String[] args) {
        try (Connection con = DBConnection.getConnection()) {
            System.out.println("--- USERS ---");
            ResultSet rs = con.createStatement().executeQuery("SELECT * FROM users");
            while (rs.next()) {
                System.out.println("User ID: " + rs.getInt("id") + " - " + rs.getString("username"));
            }

            System.out.println("--- ROOMS ---");
            rs = con.createStatement().executeQuery("SELECT * FROM rooms LIMIT 5");
            while (rs.next()) {
                System.out.println("Room ID: " + rs.getInt("id") + " - " + rs.getString("room_number"));
            }

            System.out.println("--- GUESTS ---");
            rs = con.createStatement().executeQuery("SELECT * FROM guests LIMIT 5");
            while (rs.next()) {
                System.out.println("Guest ID: " + rs.getInt("id") + " - " + rs.getString("full_name"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
