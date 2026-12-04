# Sports Club ER Diagram

```mermaid
erDiagram
    members ||--o{ memberships : has
    membership_plans ||--o{ memberships : defines
    memberships ||--o{ payments : has

    trainers ||--o{ class_sessions : leads

    members ||--o{ bookings : creates
    class_sessions ||--o{ bookings : receives

    members ||--o{ visits : makes
    class_sessions ||--o{ visits : records

    members {
        INTEGER id PK
        TEXT full_name
        TEXT email UK
        TEXT phone UK
        INTEGER age
        TEXT registered_at
    }

    trainers {
        INTEGER id PK
        TEXT full_name
        TEXT specialization
        TEXT email UK
        TEXT hired_at
    }

    membership_plans {
        INTEGER id PK
        TEXT name UK
        INTEGER duration_days
        REAL price
    }

    memberships {
        INTEGER id PK
        INTEGER member_id FK
        INTEGER plan_id FK
        TEXT start_date
        TEXT end_date
        TEXT status
    }

    payments {
        INTEGER id PK
        INTEGER membership_id FK
        REAL amount
        TEXT paid_at
        TEXT payment_method
        TEXT status
    }

    class_sessions {
        INTEGER id PK
        TEXT title
        INTEGER trainer_id FK
        TEXT session_date
        TEXT start_time
        INTEGER duration_minutes
        INTEGER capacity
        TEXT room
    }

    bookings {
        INTEGER id PK
        INTEGER member_id FK
        INTEGER class_session_id FK
        TEXT booked_at
        TEXT status
    }

    visits {
        INTEGER id PK
        INTEGER member_id FK
        INTEGER class_session_id FK
        TEXT visited_at
    }
```
