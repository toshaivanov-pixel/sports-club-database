PRAGMA foreign_keys = ON;

CREATE TABLE members (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT NOT NULL CHECK (length(trim(full_name)) >= 2),
    email TEXT NOT NULL UNIQUE CHECK (instr(email, '@') > 1),
    phone TEXT NOT NULL UNIQUE,
    age INTEGER NOT NULL CHECK (age >= 14 AND age <= 100),
    registered_at TEXT NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE trainers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT NOT NULL CHECK (length(trim(full_name)) >= 2),
    specialization TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE CHECK (instr(email, '@') > 1),
    hired_at TEXT NOT NULL
);

CREATE TABLE membership_plans (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE,
    duration_days INTEGER NOT NULL CHECK (duration_days > 0),
    price REAL NOT NULL CHECK (price > 0)
);

CREATE TABLE memberships (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    member_id INTEGER NOT NULL,
    plan_id INTEGER NOT NULL,
    start_date TEXT NOT NULL,
    end_date TEXT NOT NULL,
    status TEXT NOT NULL CHECK (status IN ('active', 'expired', 'cancelled')),
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE,
    FOREIGN KEY (plan_id) REFERENCES membership_plans(id),
    CHECK (end_date >= start_date)
);

CREATE TABLE payments (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    membership_id INTEGER NOT NULL,
    amount REAL NOT NULL CHECK (amount > 0),
    paid_at TEXT NOT NULL,
    payment_method TEXT NOT NULL CHECK (payment_method IN ('cash', 'card', 'transfer')),
    status TEXT NOT NULL CHECK (status IN ('paid', 'refunded', 'pending')),
    FOREIGN KEY (membership_id) REFERENCES memberships(id) ON DELETE CASCADE
);

CREATE TABLE class_sessions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    trainer_id INTEGER NOT NULL,
    session_date TEXT NOT NULL,
    start_time TEXT NOT NULL CHECK (start_time GLOB '[0-2][0-9]:[0-5][0-9]'),
    duration_minutes INTEGER NOT NULL CHECK (duration_minutes > 0),
    capacity INTEGER NOT NULL CHECK (capacity > 0),
    room TEXT NOT NULL,
    FOREIGN KEY (trainer_id) REFERENCES trainers(id)
);

CREATE TABLE bookings (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    member_id INTEGER NOT NULL,
    class_session_id INTEGER NOT NULL,
    booked_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status TEXT NOT NULL CHECK (status IN ('booked', 'cancelled')),
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE,
    FOREIGN KEY (class_session_id) REFERENCES class_sessions(id) ON DELETE CASCADE,
    UNIQUE (member_id, class_session_id)
);

CREATE TABLE visits (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    member_id INTEGER NOT NULL,
    class_session_id INTEGER NOT NULL,
    visited_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE,
    FOREIGN KEY (class_session_id) REFERENCES class_sessions(id) ON DELETE CASCADE,
    UNIQUE (member_id, class_session_id)
);

CREATE INDEX idx_memberships_member_id ON memberships(member_id);
CREATE INDEX idx_class_sessions_trainer_id ON class_sessions(trainer_id);
CREATE INDEX idx_bookings_member_id ON bookings(member_id);
CREATE INDEX idx_bookings_class_session_id ON bookings(class_session_id);
CREATE INDEX idx_visits_member_id ON visits(member_id);

CREATE TRIGGER check_class_capacity_on_insert
BEFORE INSERT ON bookings
FOR EACH ROW
WHEN NEW.status = 'booked'
 AND (
    SELECT COUNT(*)
    FROM bookings
    WHERE class_session_id = NEW.class_session_id
      AND status = 'booked'
) >= (
    SELECT capacity
    FROM class_sessions
    WHERE id = NEW.class_session_id
)
BEGIN
    SELECT RAISE(ABORT, 'No available places for this class');
END;

CREATE TRIGGER check_class_capacity_on_update
BEFORE UPDATE OF class_session_id, status ON bookings
FOR EACH ROW
WHEN NEW.status = 'booked'
 AND (
    SELECT COUNT(*)
    FROM bookings
    WHERE class_session_id = NEW.class_session_id
      AND status = 'booked'
      AND id != OLD.id
) >= (
    SELECT capacity
    FROM class_sessions
    WHERE id = NEW.class_session_id
)
BEGIN
    SELECT RAISE(ABORT, 'No available places for this class');
END;
