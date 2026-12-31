-- 1. How many documents were created by each user?
SELECT u.username, COUNT(d.id) AS total_documents
FROM users u
LEFT JOIN documents d ON u.id = d.author_id
GROUP BY u.id, u.username
ORDER BY total_documents DESC;

-- 2. How many documents belong to each category (and average views)?
SELECT c.name AS category,
       COUNT(d.id) AS total_documents,
       ROUND(AVG(d.view_count), 1) AS avg_views
FROM categories c
LEFT JOIN documents d ON c.id = d.category_id
GROUP BY c.id, c.name
ORDER BY total_documents DESC;

-- 3. Which tags are used most frequently?
SELECT t.name AS tag, COUNT(dt.document_id) AS usage_count
FROM tags t
JOIN document_tags dt ON t.id = dt.tag_id
GROUP BY t.id, t.name
ORDER BY usage_count DESC
LIMIT 5;

-- 4. Which users have created more than three documents?
SELECT u.username, COUNT(d.id) AS total_documents
FROM users u
JOIN documents d ON u.id = d.author_id
GROUP BY u.id, u.username
HAVING COUNT(d.id) > 3
ORDER BY total_documents DESC;

-- 5. How many documents are associated with each tag?
SELECT t.name AS tag, COUNT(dt.document_id) AS document_count
FROM tags t
LEFT JOIN document_tags dt ON t.id = dt.tag_id
GROUP BY t.id, t.name
ORDER BY t.name ASC;