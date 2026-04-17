from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker
from models import Base

DATABASE_URL = "postgresql://postgres:password@localhost:5432/student_safety"

engine = create_engine(DATABASE_URL)
SessionLocal = sessionmaker(bind=engine)

# 🔥 THIS LINE CREATES TABLES AUTOMATICALLY
Base.metadata.create_all(engine)
