from sqlalchemy import Column, String, Integer
from sqlalchemy.orm import declarative_base

Base = declarative_base()

class Student(Base):
    __tablename__ = "students"

    student_id = Column(String, primary_key=True)
    name = Column(String)
    class_name = Column(String)
    school = Column(String)
    status_code = Column(Integer)


class Parent(Base):
    __tablename__ = "parents"

    parent_id = Column(Integer, primary_key=True, autoincrement=True)
    name = Column(String)
    email = Column(String, unique=True)
    password = Column(String)
    student_id = Column(String)
