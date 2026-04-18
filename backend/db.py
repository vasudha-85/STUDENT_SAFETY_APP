from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker
from models import Base

DATABASE_URL = "postgresql://postgres:postgres@localhost:5432/student_safety"

engine = create_engine(DATABASE_URL)
SessionLocal = sessionmaker(bind=engine)

# ✅ ADD THIS FUNCTION
def init_db():
    Base.metadata.create_all(engine)
