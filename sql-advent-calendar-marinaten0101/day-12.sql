-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH daily_counts AS(
  SELECT CAST(m.sent_at AS DATE) AS sent_date,
          u.user_id, 
          u.user_name, 
          COUNT(*) AS total_messages
  FROM npn_users u
  JOIN npn_messages m
  ON u.user_id = m.sender_id 
  GROUP BY u.user_id, u.user_name, CAST(m.sent_at AS DATE)
),
ranked_users AS(
  SELECT sent_date, 
          user_id, 
          user_name,
          total_messages, 
        RANK() OVER(PARTITION BY sent_date
                ORDER BY total_messages DESC) AS activity_rank 
  FROM daily_counts
)
SELECT sent_date, 
        user_id,
        user_name, 
        total_messages
FROM ranked_users
WHERE activity_rank = 1
ORDER BY sent_date;
