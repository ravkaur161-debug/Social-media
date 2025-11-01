-- Useful Analytics Queries

-- Top liked posts
SELECT p.post_id, p.content, COUNT(l.like_id) AS likes
FROM Posts p
LEFT JOIN Likes l ON p.post_id = l.post_id
GROUP BY p.post_id, p.content
ORDER BY likes DESC;

-- Trending hashtags
SELECT h.hashtag_text, COUNT(ph.post_id) AS usage_count
FROM Hashtags h
JOIN Post_Hashtags ph ON h.hashtag_id = ph.hashtag_id
GROUP BY h.hashtag_text
ORDER BY usage_count DESC;

-- User Engagement Report
SELECT u.username, 
       (SELECT COUNT(*) FROM Posts WHERE user_id = u.user_id) AS posts,
       (SELECT COUNT(*) FROM Comments WHERE user_id = u.user_id) AS comments,
       (SELECT COUNT(*) FROM Likes WHERE user_id = u.user_id) AS likes
FROM Users u;
