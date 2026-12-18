import java.sql.*;

public class JDBCWarmup {

    public static final String DB_PATH = "/homes/iws/ishaan03/cse344/hw2/hw2.db";
    public Connection conn;

    /**
     * Executes parameterized query in the SQLite database at specified DB_PATH
     * 
     * @param minDuration the minimum duration, in minutes, a flight must have
     * @return JDBC ResultSet from executing a JDBC PreparedStatement
     */
    public ResultSet duration(int minDuration) {
      String sql = "SELECT DISTINCT f.origin_city "
                  + "FROM Flights f "
                  + "JOIN N_Numbers n ON f.tail_num = n.n_number "
                  + "JOIN Aircraft_Types a ON n.mfr_mdl_code = a.atid "
                  + "WHERE a.model LIKE '%737%' AND f.duration_mins > ?";

      try {
          PreparedStatement pstmt = this.conn.prepareStatement(sql);
          pstmt.setInt(1, minDuration);
          return pstmt.executeQuery();
      } catch (SQLException e) {
          e.printStackTrace();
          return null;
      }
  }
}
