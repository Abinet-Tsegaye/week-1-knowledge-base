-- 1. Users (5 rows)
INSERT INTO users (username, email, full_name, role, is_active, created_at) VALUES
('abebe', 'abebe@example.com', 'Abebe Kebede', 'admin', TRUE, CURRENT_TIMESTAMP),
('sara', 'sara@example.com', 'Sara Tadesse', 'author', TRUE, CURRENT_TIMESTAMP),
('dawit', 'dawit@example.com', 'Dawit Bekele', 'editor', TRUE, CURRENT_TIMESTAMP),
('hanna', 'hanna@example.com', 'Hanna Girma', 'author', TRUE, CURRENT_TIMESTAMP),
('yonas', 'yonas@example.com', 'Yonas Alemu', 'author', TRUE, CURRENT_TIMESTAMP);

-- 2. Categories (5 rows)
INSERT INTO categories (name, description, created_at) VALUES
('Python', 'Python basics and tools.', CURRENT_TIMESTAMP),
('Django', 'Django web development.', CURRENT_TIMESTAMP),
('PostgreSQL', 'Databases and SQL.', CURRENT_TIMESTAMP),
('APIs', 'REST API design.', CURRENT_TIMESTAMP),
('Testing & Auth', 'Testing and authentication.', CURRENT_TIMESTAMP);

-- 3. Tags (10 rows)
INSERT INTO tags (name, created_at) VALUES
('python', CURRENT_TIMESTAMP),
('django', CURRENT_TIMESTAMP),
('postgresql', CURRENT_TIMESTAMP),
('sql', CURRENT_TIMESTAMP),
('rest-api', CURRENT_TIMESTAMP),
('auth', CURRENT_TIMESTAMP),
('jwt', CURRENT_TIMESTAMP),
('testing', CURRENT_TIMESTAMP),
('pytest', CURRENT_TIMESTAMP),
('indexing', CURRENT_TIMESTAMP);

-- 4. Documents (20 rows)
INSERT INTO documents (title, slug, content, status, author_id, category_id, view_count, created_at, updated_at) VALUES
('Python Venv Setup', 'python-venv', 'Create isolated Python environments.', 'published', 1, 1, 100, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('Python Decorators', 'python-decorators', 'Wrap functions to add behavior.', 'published', 1, 1, 80, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('Python Type Hints', 'python-type-hints', 'Add types to function signatures.', 'published', 1, 1, 60, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('Python Exceptions', 'python-exceptions', 'Handle errors with try/except.', 'published', 1, 1, 75, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('Python PEP 8', 'python-pep8', 'Write clean, readable Python.', 'published', 1, 1, 90, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('Django Setup', 'django-setup', 'Start a new Django project.', 'published', 2, 2, 120, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('Django ORM', 'django-orm', 'Query databases in Django.', 'published', 2, 2, 140, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('Django Custom User', 'django-custom-user', 'Customize the User model.', 'published', 2, 2, 95, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('Django Signals', 'django-signals', 'Use pre_save and post_save.', 'draft', 2, 2, 30, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('Database 3NF', 'database-3nf', 'Normalize tables to 3NF.', 'published', 3, 3, 150, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('SQL Constraints', 'sql-constraints', 'Use PK, FK, UNIQUE, CHECK.', 'published', 3, 3, 110, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('PostgreSQL EXPLAIN', 'postgres-explain', 'Analyze query execution plans.', 'published', 3, 3, 85, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('PostgreSQL Triggers', 'postgres-triggers', 'Auto-update updated_at.', 'published', 3, 3, 70, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('REST API Naming', 'rest-api-naming', 'Use plural nouns for endpoints.', 'published', 4, 4, 130, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('HTTP Status Codes', 'http-status-codes', 'Return 200, 201, 400, 404.', 'published', 4, 4, 160, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('API Pagination', 'api-pagination', 'Use offset or cursor paging.', 'published', 4, 4, 65, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('API Versioning', 'api-versioning', 'Version APIs cleanly.', 'draft', 4, 4, 40, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('JWT Auth Flow', 'jwt-auth-flow', 'Secure APIs with JWT tokens.', 'published', 5, 5, 145, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('Pytest Basics', 'pytest-basics', 'Write unit tests with pytest.', 'published', 5, 5, 115, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('API Testing', 'api-testing', 'Test REST API endpoints.', 'published', 5, 5, 105, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- 5. Document-Tag links (28 rows)
INSERT INTO document_tags (document_id, tag_id) VALUES
(1, 1), (2, 1), (3, 1), (4, 1), (5, 1),
(6, 2), (7, 2), (7, 3), (8, 2), (8, 6), (9, 2),
(10, 3), (10, 4), (11, 3), (11, 4), (12, 3), (12, 10), (13, 3),
(14, 5), (15, 5), (16, 5), (17, 5),
(18, 6), (18, 7), (19, 8), (19, 9), (20, 8), (20, 5);