package flightapp;

import java.io.IOException;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;

/**
 * Runs queries against a back-end database
 */
public class Query extends QueryAbstract {
  //
  // Canned queries
  //

  // Example constant and instance variable that uses PreparedStatements.  You
  // DO NOT NEED to use this in your implementation; it's merely an example of
  // how to structure your constants, instance variables, initialization code,
  // utility functions, etc.
  private static final String FLIGHT_CAPACITY_SQL =
    "     SELECT a.num_seats"
    + "     FROM Flights f, N_Numbers n, Aircraft_Types a"
    + "    WHERE f.tail_num = n.n_number"
    + "      AND n.mfr_mdl_code = a.atid"
    + "      AND fid = ?";
  private PreparedStatement flightCapacityStmt;

  //
  // Instance variables
  //
  private String loggedInUser;
  private List<List<Flight>> itineraries;

  protected Query() throws SQLException, IOException {
    prepareStatements();
  }

  /**
   * Clear the data in any custom tables created.
   * 
   * WARNING! Do not drop any tables and do not clear the flights table.
   */
  public void clearTables() throws SQLException {
    // TODO: YOUR CODE HERE
    boolean originalAutoCommit = conn.getAutoCommit();
    try {
      conn.setAutoCommit(false);
      try (Statement stmt = conn.createStatement()) {
        stmt.executeUpdate("DELETE FROM Reservations_ishaan03");
        stmt.executeUpdate("DELETE FROM Users_ishaan03");
      }
      conn.commit();
    } catch (SQLException e) {
      conn.rollback();
      throw e;
    } finally {
      conn.setAutoCommit(originalAutoCommit);
    }
  }

  /*
   * prepare all the SQL statements in this method.
   */
  private void prepareStatements() throws SQLException {
    // Example initialization of a PreparedStatement. You DO NOT NEED to use
    // this in your implementation; it's merely an example of how to structure
    // your constants, instance variables, initialization code, utility
    // functions, etc.
    flightCapacityStmt = conn.prepareStatement(FLIGHT_CAPACITY_SQL);

    // TODO: YOUR CODE HERE
  }

  /* See QueryAbstract.java for javadoc */
  public String transaction_login(String username, String password) {
    // TODO: YOUR CODE HERE
    if (loggedInUser != null) {
      return "User already logged in\n";
    }

    String sql = "SELECT password FROM Users_ishaan03 WHERE username = ?";
    try (PreparedStatement stmt = conn.prepareStatement(sql)) {
      stmt.setString(1, username);
      try (ResultSet results = stmt.executeQuery()) {
        if (!results.next()) {
          return "Login failed\n";
        }

        byte[] saltedHash = results.getBytes("password");
        results.close();

        if (!PasswordUtils.plaintextMatchesSaltedHash(password, saltedHash)) {
          return "Login failed\n";
        }
        loggedInUser = username;
        return "Logged in as " + username + "\n";
      }
    } catch (SQLException e) {
      return "Login failed\n";
    }
  }

  /* See QueryAbstract.java for javadoc */
  public String transaction_createCustomer(String username, String password, int initAmount) {
    // TODO: YOUR CODE HERE
    if (initAmount < 0) {
      return "Failed to create user\n";
    }

    byte[] saltedHash = PasswordUtils.saltAndHashPassword(password);
    String sql = "INSERT INTO Users_ishaan03 (username, password, balance) VALUES (?, ?, ?)";

    try (PreparedStatement stmt = conn.prepareStatement(sql)) {
      stmt.setString(1, username);
      stmt.setBytes(2, saltedHash);
      stmt.setInt(3, initAmount);
      stmt.executeUpdate();
      return "Created user " + username + "\n";
    } catch (SQLException e) {
      return "Failed to create user\n";
    }
  }

  /* See QueryAbstract.java for javadoc */
  public String transaction_search(String originCity, String destinationCity, 
                                   boolean directFlight, int dayOfMonth,
                                   int numberOfItineraries) {
    itineraries = new ArrayList<>();
    if (numberOfItineraries <= 0) {
      return "Failed to search\n";
    }

    String directSql =
        "SELECT f.fid AS fid1, f.day_of_month AS day1, f.cid AS cid1, "
        + "f.op_carrier_flight_num AS flight_num1, f.origin_city AS origin1, "
        + "f.dest_city AS dest1, f.duration_mins AS duration1, a.num_seats AS capacity1, "
        + "f.price AS price1 "
        + "FROM Flights f "
        + "JOIN N_Numbers n ON f.tail_num = n.n_number "
        + "JOIN Aircraft_Types a ON n.mfr_mdl_code = a.atid "
        + "WHERE f.origin_city = ? AND f.dest_city = ? "
        + "AND f.day_of_month = ? AND f.cancelled = 0 "
        + "ORDER BY f.duration_mins, f.fid LIMIT ?";
    String twoHopSql =
        "SELECT f1.fid AS fid1, f1.day_of_month AS day1, f1.cid AS cid1, "
        + "f1.op_carrier_flight_num AS flight_num1, f1.origin_city AS origin1, "
        + "f1.dest_city AS dest1, f1.duration_mins AS duration1, a1.num_seats AS capacity1, "
        + "f1.price AS price1, f2.fid AS fid2, f2.day_of_month AS day2, f2.cid AS cid2, "
        + "f2.op_carrier_flight_num AS flight_num2, f2.origin_city AS origin2, "
        + "f2.dest_city AS dest2, f2.duration_mins AS duration2, a2.num_seats AS capacity2, "
        + "f2.price AS price2 "
        + "FROM Flights f1 "
        + "JOIN N_Numbers n1 ON f1.tail_num = n1.n_number "
        + "JOIN Aircraft_Types a1 ON n1.mfr_mdl_code = a1.atid "
        + "JOIN Flights f2 ON f1.dest_city = f2.origin_city "
        + "JOIN N_Numbers n2 ON f2.tail_num = n2.n_number "
        + "JOIN Aircraft_Types a2 ON n2.mfr_mdl_code = a2.atid "
        + "WHERE f1.origin_city = ? AND f2.dest_city = ? "
        + "AND f1.day_of_month = ? AND f2.day_of_month = ? "
        + "AND f1.cancelled = 0 AND f2.cancelled = 0 AND f1.fid <> f2.fid "
        + "ORDER BY f1.duration_mins + f2.duration_mins, f1.fid, f2.fid LIMIT ?";

    try {
      try (PreparedStatement directStmt = conn.prepareStatement(directSql)) {
        directStmt.setString(1, originCity);
        directStmt.setString(2, destinationCity);
        directStmt.setInt(3, dayOfMonth);
        directStmt.setInt(4, numberOfItineraries);

        try (ResultSet results = directStmt.executeQuery()) {
          while (results.next()) {
            itineraries.add(List.of(readFlight(results, "1")));
          }
        }
      }

      if (!directFlight && itineraries.size() < numberOfItineraries) {
        int remaining = numberOfItineraries - itineraries.size();
        try (PreparedStatement twoHopStmt = conn.prepareStatement(twoHopSql)) {
          twoHopStmt.setString(1, originCity);
          twoHopStmt.setString(2, destinationCity);
          twoHopStmt.setInt(3, dayOfMonth);
          twoHopStmt.setInt(4, dayOfMonth);
          twoHopStmt.setInt(5, remaining);

          try (ResultSet results = twoHopStmt.executeQuery()) {
            while (results.next()) {
              itineraries.add(List.of(readFlight(results, "1"), readFlight(results, "2")));
            }
          }
        }
      }

      if (itineraries.isEmpty()) {
        return "No flights match your selection\n";
      }

      itineraries.sort(Comparator
          .comparingInt((List<Flight> itinerary) -> itineraryDuration(itinerary))
          .thenComparingInt(itinerary -> itinerary.size())
          .thenComparingInt(itinerary -> itinerary.get(0).fid)
          .thenComparingInt(itinerary -> itinerary.size() == 2 ? itinerary.get(1).fid : -1));

      StringBuilder output = new StringBuilder();
      for (int i = 0; i < itineraries.size(); i++) {
        List<Flight> itinerary = itineraries.get(i);
        output.append("Itinerary ").append(i).append(": ")
            .append(itinerary.size()).append(" flight(s), ")
            .append(itineraryDuration(itinerary)).append(" minutes\n");
        for (Flight flight : itinerary) {
          output.append(flight).append("\n");
        }
      }
      return output.toString();
    } catch (SQLException e) {
      itineraries = new ArrayList<>();
      return "Failed to search\n";
    }
  }

  private Flight readFlight(ResultSet results, String suffix) throws SQLException {
    return new Flight(
        results.getInt("fid" + suffix),
        results.getInt("day" + suffix),
        results.getString("cid" + suffix),
        results.getString("flight_num" + suffix),
        results.getString("origin" + suffix),
        results.getString("dest" + suffix),
        results.getInt("duration" + suffix),
        results.getInt("capacity" + suffix),
        results.getInt("price" + suffix));
  }

  private static int itineraryDuration(List<Flight> itinerary) {
    int total = 0;
    for (Flight flight : itinerary) {
      total += flight.duration;
    }
    return total;
  }

  /* See QueryAbstract.java for javadoc */
  public String transaction_book(int itineraryId) {
    // TODO: YOUR CODE HERE
    return "Booking failed\n";
  }

  /* See QueryAbstract.java for javadoc */
  public String transaction_pay(int reservationId) {
    // TODO: YOUR CODE HERE
    return "Failed to pay for reservation " + reservationId + "\n";
  }

  /* See QueryAbstract.java for javadoc */
  public String transaction_reservations() {
    // TODO: YOUR CODE HERE
    return "Failed to retrieve reservations\n";
  }

  /**
   * Example utility function that uses PreparedStatements.  You DO NOT NEED
   * to use this in your implementation; it's merely an example of how to
   * structure your constants, instance variables, initialization code,
   * utility functions, etc.
   */
  private int getFlightCapacity(int fid) throws SQLException {
    flightCapacityStmt.clearParameters();
    flightCapacityStmt.setInt(1, fid);

    ResultSet results = flightCapacityStmt.executeQuery();
    results.next();
    int capacity = results.getInt("num_seats");
    results.close();

    return capacity;
  }

  /**
   * Utility function to determine whether an error was caused by a retryable
   * error, such as a deadlock.
   */
  private static boolean isRetryable(SQLException e) {
    return "40001".equals(e.getSQLState()) || "40P01".equals(e.getSQLState());
  }

  /**
   * A class to store information about a single flight
   */
  class Flight {
    public int fid;
    public int dayOfMonth;
    public String carrierId;
    public String carrierNum;
    public String originCity;
    public String destCity;
    public int duration;
    public int capacity;
    public int price;

    Flight(int id, int day, String carrier, String cnum, String origin, String dest, int dur,
           int cap, int pri) {
      fid = id;
      dayOfMonth = day;
      carrierId = carrier;
      carrierNum = cnum;
      originCity = origin;
      destCity = dest;
      duration = dur;
      capacity = cap;
      price = pri;
    }
    
    @Override
    public String toString() {
      return "    ID:" + fid + " Day:" + dayOfMonth + " Carrier:" + carrierId
          + " CarrierNum:" + carrierNum + " Origin:'" + originCity + "' Dest:'" + destCity
          + "' Duration:" + duration + " Capacity:" + capacity + " Price:" + price;
    }
  }
}
