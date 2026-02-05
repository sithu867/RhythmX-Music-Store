package reviews;

public class ReviewModel {

    private int reviewid;
    private String name;
    private String musicitem;
    private String reviewtitle;
    private String review;
    private String rating;

    // Default constructor
    public ReviewModel() {
    }

    // Parameterized constructor
    public ReviewModel(int reviewid, String name, String musicitem, String reviewtitle, String review, String rating) {
        this.reviewid = reviewid;
        this.name = name;
        this.musicitem = musicitem;
        this.reviewtitle = reviewtitle;
        this.review = review;
        this.rating = rating;
    }

    // Getters and Setters
    public int getReviewid() {
        return reviewid;
    }

    public void setReviewid(int reviewid) {
        this.reviewid = reviewid;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getMusicitem() {
        return musicitem;
    }

    public void setMusicitem(String musicitem) {
        this.musicitem = musicitem;
    }

    public String getReviewtitle() {
        return reviewtitle;
    }

    public void setReviewtitle(String reviewtitle) {
        this.reviewtitle = reviewtitle;
    }

    public String getReview() {
        return review;
    }

    public void setReview(String review) {
        this.review = review;
    }

    public String getRating() {
        return rating;
    }

    public void setRating(String rating) {
        this.rating = rating;
    }
}
