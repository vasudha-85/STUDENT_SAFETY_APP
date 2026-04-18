from flask import Flask, request, jsonify
from db import SessionLocal, init_db
from models import Parent, Student
from flasgger import Swagger
from flask_cors import CORS
app = Flask(__name__)
Swagger(app)


CORS(app)


# initialize DB
init_db()

# 🔹 SIGNUP
@app.route('/parent/signup', methods=['POST'])
def signup():
    """
    Parent Signup API
    ---
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: object
          properties:
            name:
              type: string
            email:
              type: string
            password:
              type: string
            studentId:
              type: string
    responses:
      200:
        description: Signup successful
    """

    data = request.json
    session = SessionLocal()

    student = session.query(Student).filter_by(
        student_id=data.get("studentId")
    ).first()

    if not student:
        return jsonify({"error": "Student not found"}), 404

    existing = session.query(Parent).filter_by(
        email=data.get("email")
    ).first()

    if existing:
        return jsonify({"error": "Parent already exists"}), 400

    parent = Parent(
        name=data.get("name"),
        email=data.get("email"),
        password=data.get("password"),
        student_id=data.get("studentId")
    )

    session.add(parent)
    session.commit()

    return jsonify({"message": "Signup successful"})


# 🔹 LOGIN
@app.route('/parent/login', methods=['POST'])
def login():
    data = request.json
    session = SessionLocal()

    parent = session.query(Parent).filter_by(
        email=data.get("email"),
        password=data.get("password")
    ).first()

    if not parent:
        return jsonify({"error": "Invalid login"}), 401

    student = session.query(Student).filter_by(
        student_id=parent.student_id
    ).first()

    return jsonify({
        "parent": parent.name,
        "student": {
            "student_id": student.student_id,
            "name": student.name,
            "class": student.class_name,
            "school": student.school
        }
    })


# 🔹 STATUS
@app.route('/student/status/<student_id>', methods=['GET'])
def status(student_id):
    session = SessionLocal()

    student = session.query(Student).filter_by(
        student_id=student_id
    ).first()

    if not student:
        return jsonify({"error": "Not found"}), 404

    status = "danger" if student.status_code == 1231 else "safe"

    return jsonify({"status": status})


@app.route('/')
def home():
    return "Backend running!"




@app.route('/parent/reset-password', methods=['POST'])
def reset_password():
    data = request.json
    session = SessionLocal()

    parent = session.query(Parent).filter_by(
        email=data.get("email")
    ).first()

    if not parent:
        return jsonify({"error": "User not found"}), 404

    parent.password = data.get("newPassword")
    session.commit()

    return jsonify({"message": "Password updated"})

@app.route('/student/location/<student_id>', methods=['GET'])
def get_location(student_id):
    session = SessionLocal()

    student = session.query(Student).filter_by(
        student_id=student_id
    ).first()

    if not student:
        return jsonify({"error": "Not found"}), 404

    return jsonify({
        "location": student.location
    })



if __name__ == '__main__':
    app.run(debug=True)