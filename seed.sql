PRAGMA foreign_keys = ON;

BEGIN TRANSACTION;

INSERT INTO membership_plans (id, name, duration_days, price) VALUES
    (1, 'Monthly', 30, 3500),
    (2, 'Quarterly', 90, 9000),
    (3, 'Annual', 365, 30000);

INSERT INTO members (id, full_name, email, phone, age, registered_at) VALUES
    (1, 'Anna Petrova', 'anna.petrova@example.com', '+79990000001', 25, date('now', '-100 days')),
    (2, 'Ivan Sidorov', 'ivan.sidorov@example.com', '+79990000002', 31, date('now', '-120 days')),
    (3, 'Maria Volkova', 'maria.volkova@example.com', '+79990000003', 28, date('now', '-90 days')),
    (4, 'Sergey Kuznetsov', 'sergey.kuznetsov@example.com', '+79990000004', 42, date('now', '-80 days')),
    (5, 'Olga Orlova', 'olga.orlova@example.com', '+79990000005', 22, date('now', '-60 days')),
    (6, 'Pavel Morozov', 'pavel.morozov@example.com', '+79990000006', 35, date('now', '-40 days'));

INSERT INTO trainers (id, full_name, specialization, email, hired_at) VALUES
    (1, 'Elena Smirnova', 'Yoga and Pilates', 'elena.smirnova@club.ru', '2024-03-01'),
    (2, 'Dmitry Volkov', 'Boxing', 'dmitry.volkov@club.ru', '2023-08-15'),
    (3, 'Alexey Lebedev', 'Functional training', 'alexey.lebedev@club.ru', '2025-01-10');

INSERT INTO class_sessions (
    id, title, trainer_id, session_date, start_time, duration_minutes, capacity, room
) VALUES
    (1, 'Morning Yoga', 1, date('now', '-20 days'), '09:00', 60, 12, 'Hall A'),
    (2, 'Evening Yoga', 1, date('now', '+2 days'), '18:00', 60, 12, 'Hall A'),
    (3, 'Boxing Basics', 2, date('now', '-15 days'), '18:00', 90, 10, 'Hall B'),
    (4, 'Functional Training', 3, date('now', '+3 days'), '19:00', 60, 15, 'Hall C'),
    (5, 'Pilates', 1, date('now', '-40 days'), '17:00', 60, 10, 'Hall A'),
    (6, 'Boxing Technique', 2, date('now', '+2 days'), '18:30', 60, 10, 'Hall B'),
    (7, 'Stretching', 3, date('now', '-3 days'), '10:00', 45, 15, 'Hall C');

INSERT INTO memberships (id, member_id, plan_id, start_date, end_date, status) VALUES
    (1, 1, 1, date('now', '-5 days'), date('now', '+25 days'), 'active'),
    (2, 2, 2, date('now', '-100 days'), date('now', '-10 days'), 'expired'),
    (3, 3, 3, date('now', '-30 days'), date('now', '+335 days'), 'active'),
    (4, 4, 1, date('now', '-80 days'), date('now', '-50 days'), 'cancelled'),
    (5, 5, 1, date('now', '-60 days'), date('now', '-30 days'), 'expired'),
    (6, 6, 2, date('now', '-10 days'), date('now', '+80 days'), 'active');

INSERT INTO payments (id, membership_id, amount, paid_at, payment_method, status) VALUES
    (1, 1, 3500, date('now', '-5 days'), 'card', 'paid'),
    (2, 2, 9000, date('now', '-100 days'), 'transfer', 'paid'),
    (3, 3, 30000, date('now', '-30 days'), 'card', 'paid'),
    (4, 4, 3500, date('now', '-80 days'), 'card', 'refunded'),
    (5, 5, 3500, date('now', '-60 days'), 'cash', 'paid'),
    (6, 6, 9000, date('now', '-10 days'), 'transfer', 'paid');

INSERT INTO bookings (id, member_id, class_session_id, booked_at, status) VALUES
    (1, 1, 1, datetime('now', '-22 days'), 'booked'),
    (2, 2, 1, datetime('now', '-22 days'), 'booked'),
    (3, 3, 1, datetime('now', '-22 days'), 'booked'),
    (4, 4, 2, datetime('now', '-2 days'), 'booked'),
    (5, 1, 2, datetime('now', '-2 days'), 'booked'),
    (6, 5, 3, datetime('now', '-17 days'), 'booked'),
    (7, 2, 3, datetime('now', '-17 days'), 'booked'),
    (8, 3, 4, datetime('now', '-1 day'), 'booked'),
    (9, 1, 6, datetime('now', '-1 day'), 'booked'),
    (10, 6, 7, datetime('now', '-5 days'), 'booked'),
    (11, 4, 5, datetime('now', '-42 days'), 'booked');

INSERT INTO visits (id, member_id, class_session_id, visited_at) VALUES
    (1, 1, 1, datetime('now', '-20 days', '+2 minutes')),
    (2, 2, 1, datetime('now', '-20 days', '+5 minutes')),
    (3, 3, 1, datetime('now', '-20 days', '+3 minutes')),
    (4, 5, 3, datetime('now', '-15 days', '+4 minutes')),
    (5, 2, 3, datetime('now', '-15 days', '+1 minutes')),
    (6, 6, 7, datetime('now', '-3 days', '+2 minutes')),
    (7, 4, 5, datetime('now', '-40 days', '+5 minutes'));

COMMIT;
