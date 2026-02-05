
package webpackage;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;


import common.DBConnection;

public class SongController {
    private static Connection con = null;
    private static Statement stmt = null;
    private static ResultSet rs = null;

    // Capitalize the first letter of the title
    private static String capitalizeTitle(String title) {
        if (title == null || title.isEmpty()) return title;
        return title.substring(0, 1).toUpperCase() + title.substring(1);
    }

    // Check for duplicate song title
    public static boolean songExists(String title) {
        boolean exists = false;
        try {
            con =DBConnection.getInstance().getConnection();
            stmt = con.createStatement();
            String checkSql = "SELECT * FROM song WHERE title = '" + title + "'";
            rs = stmt.executeQuery(checkSql);
            exists = rs.next();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return exists;
    }

    // Insert Song
    public static boolean insertdata(String title, String genre, String duration, String song_description, int artist_id) {
        boolean isSuccess = false;
        try {
            title = capitalizeTitle(title);
            if (songExists(title)) {
                return false; // Don't insert duplicate
            }
            con =DBConnection.getInstance().getConnection();
            stmt = con.createStatement();
            String sql = "INSERT INTO song (sid, title, genre, duration, song_description, artist_id) " +
                         "VALUES (0, '" + title + "', '" + genre + "', '" + duration + "', '" + song_description + "', " + artist_id + ")";
            int rs = stmt.executeUpdate(sql);
            isSuccess = rs > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    // Get All Songs
    public static List<SongModel> getAllSong() {
        ArrayList<SongModel> songs = new ArrayList<>();
        try {
            con = DBConnection.getInstance().getConnection();
            stmt = con.createStatement();
            String sql = "SELECT * FROM song";
            rs = stmt.executeQuery(sql);
            while (rs.next()) {
                SongModel s = new SongModel();
                s.setSid(rs.getInt("sid"));
                s.setTitle(rs.getString("title"));
                s.setGenre(rs.getString("genre"));
                s.setDuration(rs.getString("duration"));
                s.setSong_description(rs.getString("song_description"));
                s.setArtist_id(rs.getInt("artist_id"));
                songs.add(s);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return songs;
    }

    // Get By Id
    public static List<SongModel> getById(String id) {
        int convertedID = Integer.parseInt(id);
        ArrayList<SongModel> songList = new ArrayList<>();
        try {
            con = DBConnection.getInstance().getConnection();
            stmt = con.createStatement();
            String sql = "SELECT * FROM song WHERE sid = " + convertedID;
            rs = stmt.executeQuery(sql);
            while (rs.next()) {
                SongModel s = new SongModel();
                s.setSid(rs.getInt("sid"));
                s.setTitle(rs.getString("title"));
                s.setGenre(rs.getString("genre"));
                s.setDuration(rs.getString("duration"));
                s.setSong_description(rs.getString("song_description"));
                s.setArtist_id(rs.getInt("artist_id"));
                songList.add(s);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return songList;
    }

    // Update Song
    public static boolean updatedata(int sid, String title, String genre, String duration, String description, int artist_id) {
        boolean isSuccess = false;
        try {
            title = capitalizeTitle(title);
            con = DBConnection.getInstance().getConnection();
            stmt = con.createStatement();
            String sql = "UPDATE song SET title = '" + title + "', genre = '" + genre + "', duration = '" + duration +
                         "', song_description = '" + description + "' WHERE sid = " + sid + " AND artist_id = " + artist_id;
            int rows = stmt.executeUpdate(sql);
            isSuccess = rows > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    // Delete Song
    public static boolean deletedata(String sid) {
        boolean isSuccess = false;
        try {
            int convID = Integer.parseInt(sid);
            con = DBConnection.getInstance().getConnection();
            stmt = con.createStatement();
            String sql = "DELETE FROM song WHERE sid = " + convID;
            int rs = stmt.executeUpdate(sql);
            isSuccess = rs > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    public static List<SongModel> searchSongsByTitle(String keyword) {
        List<SongModel> songs = new ArrayList<>();
        try {
            con = DBConnection.getInstance().getConnection();
            String sql = "SELECT * FROM song WHERE title LIKE ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, "%" + keyword + "%");
            rs = ps.executeQuery();

            while (rs.next()) {
                SongModel s = new SongModel();
                s.setSid(rs.getInt("sid"));
                s.setTitle(rs.getString("title"));
                s.setGenre(rs.getString("genre"));
                s.setDuration(rs.getString("duration"));
                s.setSong_description(rs.getString("song_description"));
                s.setArtist_id(rs.getInt("artist_id"));
                songs.add(s);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return songs;
    }

}