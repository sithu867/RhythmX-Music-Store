package music_store_Package;

import java.sql.Connection;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import common.DBConnection;

public class createPlalyistController {

	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;

	// Insert Data Function
	public static boolean insertdata(String playlist_name, String select_song, String select_genre, String description, String privacy) {
		boolean isSuccess = false;
		try {
			con = DBConnection.getInstance().getConnection();
			stmt = con.createStatement();
			String sql = "INSERT INTO createPlaylist VALUES (0, '" + playlist_name + "', '" + select_song + "', '" + select_genre + "', '" + description + "', '" + privacy + "')";
			int rs = stmt.executeUpdate(sql);
			isSuccess = rs > 0;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}

	// Check for duplicate playlist name
	public static boolean isPlaylistNameExists(String playlistName) {
		boolean exists = false;
		try {
			con = DBConnection.getInstance().getConnection();
			String sql = "SELECT id FROM createPlaylist WHERE playlist_name = ?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, playlistName);
			rs = ps.executeQuery();
			exists = rs.next();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return exists;
	}

	// Get Playlist by ID
	public static List<createPlaylistModel> getById(String id) {
		int convertedID = Integer.parseInt(id);
		ArrayList<createPlaylistModel> list = new ArrayList<>();

		try {
			con = DBConnection.getInstance().getConnection();
			stmt = con.createStatement();
			String sql = "SELECT * FROM createPlaylist WHERE id = '" + convertedID + "'";
			rs = stmt.executeQuery(sql);

			while (rs.next()) {
				createPlaylistModel cp = new createPlaylistModel(
					rs.getInt(1), rs.getString(2), rs.getString(3),
					rs.getString(4), rs.getString(5), rs.getString(6)
				);
				list.add(cp);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	// Get All Playlists
	public static List<createPlaylistModel> getAllcreateplaylist() {
		ArrayList<createPlaylistModel> list = new ArrayList<>();
		try {
			con = DBConnection.getInstance().getConnection();
			stmt = con.createStatement();
			rs = stmt.executeQuery("SELECT * FROM createPlaylist");
			while (rs.next()) {
				createPlaylistModel cp = new createPlaylistModel(
					rs.getInt(1), rs.getString(2), rs.getString(3),
					rs.getString(4), rs.getString(5), rs.getString(6)
				);
				list.add(cp);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	// Update Playlist
	public static boolean updatedata(String id, String playlist_name, String select_song, String select_genre, String description, String privacy) {
		try {
			con = DBConnection.getInstance().getConnection();
			stmt = con.createStatement();
			String sql = "UPDATE createPlaylist SET playlist_name='" + playlist_name + "', select_song='" + select_song
					+ "', select_genre='" + select_genre + "', description='" + description + "', privacy='" + privacy
					+ "' WHERE id=" + id;
			int rs = stmt.executeUpdate(sql);
			isSuccess = rs > 0;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}

	// Delete Playlist
	public static boolean deletedata(String id) {
		int convID = Integer.parseInt(id);
		try {
			con = DBConnection.getInstance().getConnection();
			stmt = con.createStatement();
			String sql = "DELETE FROM createPlaylist WHERE id=" + convID;
			int rs = stmt.executeUpdate(sql);
			isSuccess = rs > 0;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
}
