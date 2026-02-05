package reviews;

import java.sql.Connection;

import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;


import common.DBConnection;

public class ReviewController {
    private static boolean isSuccess;
    private static Connection con = null;
    private static Statement stmt = null;
    private static ResultSet rs = null;

    // Insert review data
    public static boolean insertdata(String name, String musicitem, String reviewtitle, String review, String rating) {
        boolean isSuccess = false;
        try {
            con = DBConnection.getInstance().getConnection();
            stmt = con.createStatement();

            String sql = "INSERT INTO review_details (name, musicitem, reviewtitle, review, rating) " +
                         "VALUES ('" + name + "','" + musicitem + "','" + reviewtitle + "','" + review + "','" + rating + "')";

            int rs = stmt.executeUpdate(sql);
            isSuccess = rs > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    // Retrieve review by ID
    public static List<ReviewModel> getById(String reviewId) {
        int convertedID = Integer.parseInt(reviewId);
        ArrayList<ReviewModel> review_details = new ArrayList<>();

        try {
            con = DBConnection.getInstance().getConnection();
            stmt = con.createStatement();

            String sql = "SELECT * FROM review_details WHERE reviewid = " + convertedID;
            rs = stmt.executeQuery(sql);

            while (rs.next()) {
                int reviewid = rs.getInt("reviewid");
                String name = rs.getString("name");
                String musicitem = rs.getString("musicitem");
                String reviewtitle = rs.getString("reviewtitle");
                String review = rs.getString("review");
                String rating = rs.getString("rating");

                ReviewModel rw = new ReviewModel(reviewid, name, musicitem, reviewtitle, review, rating);
                review_details.add(rw);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return review_details;
    }

    // Get all reviews
    public static List<ReviewModel> getAllreview_details() {
        ArrayList<ReviewModel> reviews_details = new ArrayList<>();
        try {
            con = DBConnection.getInstance().getConnection();
            stmt = con.createStatement();

            String sql = "SELECT * FROM review_details";
            rs = stmt.executeQuery(sql);

            while (rs.next()) {
                int reviewid = rs.getInt("reviewid");
                String name = rs.getString("name");
                String musicitem = rs.getString("musicitem");
                String reviewtitle = rs.getString("reviewtitle");
                String review = rs.getString("review");
                String rating = rs.getString("rating");

                ReviewModel rw = new ReviewModel(reviewid, name, musicitem, reviewtitle, review, rating);
                reviews_details.add(rw);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return reviews_details;
    }

    // Update Data
    public static boolean updatedata(String reviewid, String name, String musicitem, String reviewtitle, String review, String rating) {
        try {
            con = DBConnection.getInstance().getConnection();
            stmt = con.createStatement();

            String sql = "UPDATE review_details SET name='" + name + "', musicitem='" + musicitem + "', reviewtitle='" + reviewtitle + "', review='" + review + "', rating='" + rating + "' WHERE reviewid='" + reviewid + "'";
            int rs = stmt.executeUpdate(sql);
            isSuccess = rs > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    // Delete Data
    public static boolean deletedata(String reviewid) {
        boolean isSuccess = false;
        int convID = Integer.parseInt(reviewid);
        try {
            con =DBConnection.getInstance().getConnection();
            stmt = con.createStatement();

            String sql = "DELETE FROM review_details WHERE reviewid = '" + convID + "'";
            int rs = stmt.executeUpdate(sql);

            isSuccess = rs > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }
}
