from pathlib import Path
import sqlite3

project_dir = Path(__file__).resolve().parent
sql_path = project_dir / "college_management.sql"
database_path = project_dir / "college_management.db"

connection = sqlite3.connect(database_path)
connection.row_factory = sqlite3.Row

try:
    connection.executescript(sql_path.read_text(encoding="utf-8"))

    queries = {
        "All departments": "SELECT * FROM departments",
        "All students": "SELECT * FROM students",
        "One-to-one: student profiles": """
            SELECT s.student_name, sp.phone, sp.address
            FROM students s
            INNER JOIN student_profiles sp ON s.student_id = sp.student_id
        """,
        "One-to-many: department students": """
            SELECT d.department_name, s.student_name
            FROM departments d
            INNER JOIN students s ON d.department_id = s.department_id
        """,
        "Many-to-many: student enrollments": """
            SELECT s.student_name, c.course_name, e.enrollment_date, e.status
            FROM enrollments e
            INNER JOIN students s ON s.student_id = e.student_id
            INNER JOIN courses c ON c.course_id = e.course_id
        """,
        "Course summary": "SELECT * FROM student_course_summary",
    }

    print("College Management System - query results")
    print("=" * 52)
    for title, sql in queries.items():
        rows = connection.execute(sql).fetchall()
        print(f"\n{title} ({len(rows)} rows)")
        if rows:
            print(" | ".join(rows[0].keys()))
            for row in rows:
                print(" | ".join(str(value) for value in row))

    print("\nDatabase:", database_path)
finally:
    connection.close()
