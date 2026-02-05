package music_store_Package;

public class createPlaylistModel {
	private int id;
	private String playlist_name;
	private String select_song;
	private String select_genre;
	private String description;
	private String privacy;  
	
	
	//Overloaded constructor
	public createPlaylistModel(int id, String playlist_name, String select_song, String select_genre,
			String description, String privacy) {
		super();
		this.id = id;
		this.playlist_name = playlist_name;
		this.select_song = select_song;
		this.select_genre = select_genre;
		this.description = description;
		this.privacy = privacy;
	}

	//getters & setters
	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getPlaylist_name() {
		return playlist_name;
	}

	public void setPlaylist_name(String playlist_name) {
		this.playlist_name = playlist_name;
	}

	public String getSelect_song() {
		return select_song;
	}

	public void setSelect_song(String select_song) {
		this.select_song = select_song;
	}

	public String getSelect_genre() {
		return select_genre;
	}

	public void setSelect_genre(String select_genre) {
		this.select_genre = select_genre;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getPrivacy() {
		return privacy;
	}

	public void setPrivacy(String privacy) {
		this.privacy = privacy;
	}
	

}
