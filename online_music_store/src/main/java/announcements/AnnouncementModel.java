package announcements;

public class AnnouncementModel {
    private int id;
    private String title;
    private String content;
    private String category;
    private String targetAudience;
    private String releaseDate;
    private String publishedBy;
    private String publisherEmail;
    private String publishDate;
    
  //Overloaded constructor
	public AnnouncementModel(int id, String title, String content, String category, String targetAudience,
			String releaseDate, String publishedBy, String publisherEmail, String publishDate) {
		super();
		this.id = id;
		this.title = title;
		this.content = content;
		this.category = category;
		this.targetAudience = targetAudience;
		this.releaseDate = releaseDate;
		this.publishedBy = publishedBy;
		this.publisherEmail = publisherEmail;
		this.publishDate = publishDate;
	}
	
	//getters & setters
	public int getId() {
		return id;
	}
	
	public void setId(int id) {
		this.id = id;
	}
	
	public String getTitle() {
		return title;
	}
	
	public void setTitle(String title) {
		this.title = title;
	}
	
	public String getContent() {
		return content;
	}
	
	public void setContent(String content) {
		this.content = content;
	}
	
	public String getCategory() {
		return category;
	}
	
	public void setCategory(String category) {
		this.category = category;
	}
	
	public String getTargetAudience() {
		return targetAudience;
	}
	
	public void setTargetAudience(String targetAudience) {
		this.targetAudience = targetAudience;
	}
	
	public String getReleaseDate() {
		return releaseDate;
	}
	
	public void setReleaseDate(String releaseDate) {
		this.releaseDate = releaseDate;
	}
	
	public String getPublishedBy() {
		return publishedBy;
	}
	
	public void setPublishedBy(String publishedBy) {
		this.publishedBy = publishedBy;
	}
	
	public String getPublisherEmail() {
		return publisherEmail;
	}
	
	public void setPublisherEmail(String publisherEmail) {
		this.publisherEmail = publisherEmail;
	}
	
	public String getPublishDate() {
		return publishDate;
	}
	
	public void setPublishDate(String publishDate) {
		this.publishDate = publishDate;
	}

    
}