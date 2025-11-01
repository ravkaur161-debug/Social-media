-- Social Media System Table Definitions (Oracle)

CREATE TABLE Users (
    user_id NUMBER PRIMARY KEY,
    username VARCHAR2(100) UNIQUE,
    full_name VARCHAR2(200),
    email VARCHAR2(200),
    created_at DATE
);

CREATE TABLE Posts (
    post_id NUMBER PRIMARY KEY,
    user_id NUMBER REFERENCES Users(user_id),
    content VARCHAR2(1000),
    created_at DATE
);

CREATE TABLE Comments (
    comment_id NUMBER PRIMARY KEY,
    post_id NUMBER REFERENCES Posts(post_id),
    user_id NUMBER REFERENCES Users(user_id),
    comment_text VARCHAR2(500),
    created_at DATE
);

CREATE TABLE Likes (
    like_id NUMBER PRIMARY KEY,
    post_id NUMBER REFERENCES Posts(post_id),
    user_id NUMBER REFERENCES Users(user_id),
    liked_at DATE
);

CREATE TABLE Followers (
    follower_id NUMBER REFERENCES Users(user_id),
    following_id NUMBER REFERENCES Users(user_id),
    PRIMARY KEY (follower_id, following_id)
);

CREATE TABLE Hashtags (
    hashtag_id NUMBER PRIMARY KEY,
    hashtag_text VARCHAR2(100)
);

CREATE TABLE Post_Hashtags (
    post_id NUMBER REFERENCES Posts(post_id),
    hashtag_id NUMBER REFERENCES Hashtags(hashtag_id),
    PRIMARY KEY (post_id, hashtag_id)
);
