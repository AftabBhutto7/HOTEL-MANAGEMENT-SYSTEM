import java.sql.*;
import hotel.util.DBConnection;

public class TestDB {
    public static void main(String[] args) {
        try {
            Connection con = DBConnection.getConnection();
            ResultSet rs = con.getMetaData().getColumns(null, null, "bookings", null);
            while (rs.next()) {
                System.out.println(rs.getString("COLUMN_NAME") + " - " + rs.getString("TYPE_NAME"));
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
