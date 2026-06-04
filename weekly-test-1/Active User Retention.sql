SELECT '7' as month, COUNT(*) FROM (
SELECT DISTINCT B.user_id
  FROM user_actions AS B
  JOIN user_actions AS C
  ON B.user_id = C.user_id
  WHERE B.event_date BETWEEN '07/01/2022' AND '07/31/2022' AND 
  C.event_date BETWEEN '06/01/2022' AND '06/30/2022'
) AS monthly_active_users;