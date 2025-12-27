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

SELECT sent_at, user_name, message_count, user_rank
FROM(
SELECT CAST(m.sent_at AS DATE) sent_at,
 u.user_name,
  COUNT(m.message_id) message_count,
  RANK() OVER (PARTITION BY CAST(sent_at AS DATE) ORDER BY COUNT(m.message_id) DESC) user_rank
FROM npn_messages m
LEFT JOIN npn_users u
ON m.sender_id = u.user_id
GROUP BY CAST(m.sent_at AS DATE), u.user_name
  )
WHERE user_rank = 1
