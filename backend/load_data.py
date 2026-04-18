import pandas as pd
from db import SessionLocal
from models import Student

def load_excel_to_db():
    session = SessionLocal()

    df = pd.read_excel("students.xlsx")
    print("Excel loaded...")

    for _, row in df.iterrows():
        existing = session.query(Student).filter_by(
            student_id=row["student_id"]
        ).first()

        if existing:
            print(f"Skipping {row['student_id']}")
            continue

        student = Student(
            student_id=row["student_id"],
            name=row["name"],
            class_name=row["class"],
            school=row["school"],
            status_code=row["status_code"],
                location=row["location"]
        )

        session.add(student)
        
    session.commit()
    session.close()

    print("Data inserted successfully!")

if __name__ == "__main__":
    load_excel_to_db()
