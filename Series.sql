CREATE TABLE HackerNews (
    post_id INT PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(50),
    score INT,
    comments INT,
    post_type VARCHAR(20),   -- story, ask, show
    post_date DATE
);
INSERT INTO HackerNews VALUES
(1, 'AI is transforming coding', 'karan123', 150, 40, 'story', '2026-04-20'),
(2, 'Ask HN: Best programming language?', 'dev_guru', 80, 60, 'ask', '2026-04-21'),
(3, 'Show HN: My new app', 'startup_guy', 120, 30, 'show', '2026-04-22'),
(4, 'Cybersecurity trends 2026', 'tech_master', 200, 90, 'story', '2026-04-23'),
(5, 'Ask HN: Career advice', 'coder01', 60, 25, 'ask', '2026-04-24'),
(6, 'Open-source contributions guide', 'karan123', 170, 50, 'story', '2026-04-25');
SELECT title, score, comments
FROM HackerNews
WHERE score > 100 AND comments > 30
ORDER BY score DESC;
SELECT MAX(score) AS highest_score FROM HackerNews;
SELECT AVG(comments) AS avg_comments FROM HackerNews;
SELECT post_type, AVG(score) AS avg_score
FROM HackerNews
GROUP BY post_type;
SELECT post_type, AVG(score) AS avg_score
FROM HackerNews
GROUP BY post_type;
SELECT post_type, AVG(score) AS avg_score
FROM HackerNews
GROUP BY post_type
HAVING AVG(score) > 100;
SELECT author, SUM(score) AS total_score
FROM HackerNews
GROUP BY author
ORDER BY total_score DESC;
SELECT title, author, score, comments
FROM HackerNews
WHERE score > (
    SELECT AVG(score) FROM HackerNews
)
ORDER BY score DESC, comments DESC;