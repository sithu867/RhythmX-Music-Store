package webpackage;

public class SongModel {
    private int sid;
    private String title;
    private String genre;
    private String duration;
    private String song_description;
    private int artist_id;
	
    

    // Constructor
    public SongModel(int sid, String title, String genre, String duration, String song_description, int artist_id) {
        this.sid = sid;
        this.title = title;
        this.genre = genre;
        this.duration = duration;
        this.song_description = song_description;
        this.artist_id = artist_id;
  
    }
    public SongModel() {
        // Default constructor needed for empty object creation
    }


    // Getters and Setters
    public int getSid() {
        return sid;
    }

    public void setSid(int sid) {
        this.sid = sid;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getGenre() {
        return genre;
    }

    public void setGenre(String genre) {
        this.genre = genre;
    }

    public String getDuration() {
        return duration;
    }

    public void setDuration(String duration) {
        this.duration = duration;
    }

    public String getSong_description() {
        return song_description;
    }

    public void setSong_description(String song_description) {
        this.song_description = song_description;
    }

    public int getArtist_id() {
        return artist_id;
    }

    public void setArtist_id(int artist_id) {
        this.artist_id = artist_id;
    }
   
    
}
