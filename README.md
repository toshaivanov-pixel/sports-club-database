# Sports Club Database

SQLite database for managing a sports club: members, trainers, memberships, payments, scheduled classes, bookings, and visits.

## Repository contents

| File or directory | Purpose |
| --- | --- |
| `schema.sql` | Creates tables, foreign keys, constraints, indexes, and capacity triggers. |
| `seed.sql` | Adds 49 meaningful test records. |
| `checks.sql` | Contains 10 verification and analytical queries. |
| `erd.md` | ER diagram source in Mermaid format. |
| `sports.db` | SQLite database file, created after executing the SQL scripts. |
| `erd.png` | Exported ER diagram image, created in DBeaver. |
| `screenshots/` | Screenshots of tables, diagram, and query results from DBeaver. |

## Tables

| Table | Purpose |
| --- | --- |
| `members` | Club members and their contact details. |
| `trainers` | Trainers, their specializations, and contacts. |
| `membership_plans` | Available membership plans with duration and price. |
| `memberships` | Memberships purchased by members. |
| `payments` | Payments for purchased memberships. |
| `class_sessions` | Individual classes in the timetable. |
| `bookings` | Members registered for class sessions. |
| `visits` | Actual member attendance at sessions. |

## Relationships

- One member can have many memberships, bookings, and visits.
- One membership plan can be used in many memberships.
- One membership can have one or more payments.
- One trainer can lead many class sessions.
- A class session can have many bookings and visits.
- `bookings` implements the many-to-many relationship between members and classes.

## Constraints and data integrity

- Every table has an `id` primary key.
- Required fields use `NOT NULL`.
- E-mail addresses are unique for members and trainers; member phone numbers are also unique.
- A member must be between 14 and 100 years old.
- Plan duration, plan price, payment amount, class duration, and class capacity must be greater than zero.
- Membership end date cannot be earlier than its start date.
- Values such as membership, payment, and booking statuses are restricted with `CHECK`.
- Foreign keys protect all table relationships.
- A member cannot book or visit the same class session twice due to composite `UNIQUE` constraints.
- Two triggers prevent booking a class after its capacity has been reached.
- Indexes are added for frequently used foreign-key lookups.

## Verification queries

`checks.sql` contains ten queries that show:

1. Members with an active membership.
2. Number of booked members by class date.
3. Trainers and their classes.
4. Members who have not visited during the last 30 days.
5. Top three most popular class types.
6. Revenue by membership plan.
7. Scheduling conflicts for a member.
8. Available places in each class.
9. Members without an active membership.
10. Number of visits for each trainer.

## How to run in DBeaver

1. Create a new **SQLite** connection and choose a location for `sports.db`.
2. Open and execute `schema.sql` using **Execute SQL Script** (or `Alt+X`).
3. Open and execute `seed.sql` once using **Execute SQL Script**.
4. Open `checks.sql`, select a query, and execute it with `Ctrl+Enter`; inspect its result below the editor.

After running the scripts, refresh the connection in Database Navigator. Use the DBeaver ER Diagram tool to export the diagram as `erd.png`, and save screenshots of the tables and query results to `screenshots/`.

## Notes

- Test data uses SQLite relative dates such as `date('now', '-5 days')`, so active memberships and date-based checks stay relevant whenever the script is executed.
- To start over, create a new empty `sports.db` file and run the scripts in the order above. Do not execute `seed.sql` twice against the same database because unique values would conflict.
