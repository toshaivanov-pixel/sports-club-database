PRAGMA foreign_keys = ON;

-- 1. Members with an active membership today.
SELECT
    m.full_name AS member,
    mp.name AS membership_plan,
    ms.start_date,
    ms.end_date
FROM memberships AS ms
JOIN members AS m ON m.id = ms.member_id
JOIN membership_plans AS mp ON mp.id = ms.plan_id
WHERE ms.status = 'active'
  AND date('now') BETWEEN ms.start_date AND ms.end_date
ORDER BY m.full_name;

-- 2. Number of booked members for every class date.
SELECT
    cs.session_date,
    COUNT(DISTINCT b.member_id) AS booked_members
FROM class_sessions AS cs
LEFT JOIN bookings AS b
    ON b.class_session_id = cs.id
   AND b.status = 'booked'
GROUP BY cs.session_date
ORDER BY cs.session_date;

-- 3. Trainers and the classes they lead.
SELECT
    t.full_name AS trainer,
    t.specialization,
    GROUP_CONCAT(cs.title || ' (' || cs.session_date || ' ' || cs.start_time || ')', '; ') AS classes
FROM trainers AS t
LEFT JOIN class_sessions AS cs ON cs.trainer_id = t.id
GROUP BY t.id, t.full_name, t.specialization
ORDER BY t.full_name;

-- 4. Members who have not visited the club during the last 30 days.
SELECT
    m.full_name AS member,
    MAX(v.visited_at) AS last_visit
FROM members AS m
LEFT JOIN visits AS v ON v.member_id = m.id
GROUP BY m.id, m.full_name
HAVING last_visit IS NULL OR date(last_visit) < date('now', '-30 days')
ORDER BY last_visit;

-- 5. Top 3 most popular class types by number of bookings.
SELECT
    cs.title AS class_name,
    COUNT(b.id) AS bookings_count
FROM class_sessions AS cs
LEFT JOIN bookings AS b
    ON b.class_session_id = cs.id
   AND b.status = 'booked'
GROUP BY cs.title
ORDER BY bookings_count DESC, cs.title
LIMIT 3;

-- 6. Club revenue by membership plan (only completed payments).
SELECT
    mp.name AS membership_plan,
    COUNT(p.id) AS completed_payments,
    ROUND(SUM(p.amount), 2) AS revenue
FROM membership_plans AS mp
LEFT JOIN memberships AS ms ON ms.plan_id = mp.id
LEFT JOIN payments AS p
    ON p.membership_id = ms.id
   AND p.status = 'paid'
GROUP BY mp.id, mp.name
ORDER BY revenue DESC;

-- 7. Schedule conflicts: the same member has overlapping booked classes.
SELECT
    m.full_name AS member,
    first_class.title AS first_class,
    first_class.session_date,
    first_class.start_time AS first_start,
    second_class.title AS second_class,
    second_class.start_time AS second_start
FROM bookings AS first_booking
JOIN bookings AS second_booking
    ON second_booking.member_id = first_booking.member_id
   AND second_booking.id > first_booking.id
   AND second_booking.status = 'booked'
JOIN members AS m ON m.id = first_booking.member_id
JOIN class_sessions AS first_class ON first_class.id = first_booking.class_session_id
JOIN class_sessions AS second_class ON second_class.id = second_booking.class_session_id
WHERE first_booking.status = 'booked'
  AND first_class.session_date = second_class.session_date
  AND datetime(first_class.session_date || ' ' || first_class.start_time)
      < datetime(second_class.session_date || ' ' || second_class.start_time,
                 '+' || second_class.duration_minutes || ' minutes')
  AND datetime(second_class.session_date || ' ' || second_class.start_time)
      < datetime(first_class.session_date || ' ' || first_class.start_time,
                 '+' || first_class.duration_minutes || ' minutes')
ORDER BY m.full_name, first_class.session_date;

-- 8. Available places in every class session.
SELECT
    cs.title AS class_name,
    cs.session_date,
    cs.start_time,
    cs.capacity,
    COUNT(b.id) AS booked_places,
    cs.capacity - COUNT(b.id) AS available_places
FROM class_sessions AS cs
LEFT JOIN bookings AS b
    ON b.class_session_id = cs.id
   AND b.status = 'booked'
GROUP BY cs.id, cs.title, cs.session_date, cs.start_time, cs.capacity
ORDER BY cs.session_date, cs.start_time;

-- 9. Members without a currently active membership.
SELECT
    m.full_name AS member,
    m.email
FROM members AS m
WHERE NOT EXISTS (
    SELECT 1
    FROM memberships AS ms
    WHERE ms.member_id = m.id
      AND ms.status = 'active'
      AND date('now') BETWEEN ms.start_date AND ms.end_date
)
ORDER BY m.full_name;

-- 10. Number of attended sessions for each trainer.
SELECT
    t.full_name AS trainer,
    COUNT(v.id) AS visits_count
FROM trainers AS t
LEFT JOIN class_sessions AS cs ON cs.trainer_id = t.id
LEFT JOIN visits AS v ON v.class_session_id = cs.id
GROUP BY t.id, t.full_name
ORDER BY visits_count DESC, t.full_name;
