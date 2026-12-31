## Index Analysis
- **Query analyzed:** `SELECT * FROM documents WHERE category_id = 1;`
- **Indexes added (`database/indexes.sql`):** `idx_documents_category_id` on `documents(category_id)` and `idx_documents_author_id` on `documents(author_id)`.
- **Why selected:** Both columns are foreign keys commonly used in `WHERE` filters and `JOIN` operations.
- **Before (Seq Scan):**
  ```text
  Seq Scan on documents  (cost=0.00..1.25 rows=1 width=998) (actual time=0.032..0.036 rows=5 loops=1)
    Filter: (category_id = 1)
    Rows Removed by Filter: 15
  Execution Time: 0.155 ms

  Seq Scan on documents  (cost=0.00..1.25 rows=1 width=998) (actual time=0.119..0.129 rows=5 loops=1)
  Filter: (category_id = 1)
  Rows Removed by Filter: 15
Execution Time: 7.155 ms