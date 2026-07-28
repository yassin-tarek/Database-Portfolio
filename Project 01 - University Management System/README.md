# 🎓 Mini Project 01 – University Management System

## 📌 Overview

The **University Management System** is a relational database project developed using **MySQL**. It simulates the core operations of a university by managing students, departments, courses, and enrolments while demonstrating fundamental database design principles and SQL querying techniques.

This project was built as part of my database learning journey to strengthen my understanding of relational databases and SQL.

---

## 🎯 Objectives

* Design a well-structured relational database.
* Implement relationships using primary and foreign keys.
* Practise writing SQL queries for real-world scenarios.
* Perform data retrieval, analysis, and manipulation using SQL.

---

## 🗂️ Database Schema

The database consists of the following tables:

| Table           | Description                                                           |
| --------------- | --------------------------------------------------------------------- |
| **Departments** | Stores department information.                                        |
| **Students**    | Stores student records and department assignments.                    |
| **Courses**     | Stores available courses offered by departments.                      |
| **Enrollments** | Represents student enrolments in courses (Many-to-Many relationship). |

---

## 🧩 Entity Relationships

* One Department ➜ Many Students
* One Department ➜ Many Courses
* One Student ➜ Many Enrolments
* One Course ➜ Many Enrolments
* Students and Courses are connected through the **Enrollments** table.

---

## 🚀 Features

* ✅ Database creation
* ✅ Table creation with constraints
* ✅ Primary Keys
* ✅ Foreign Keys
* ✅ One-to-Many relationships
* ✅ Many-to-Many relationships
* ✅ CRUD operations
* ✅ Aggregate Functions
* ✅ GROUP BY & HAVING
* ✅ INNER JOIN
* ✅ LEFT JOIN
* ✅ RIGHT JOIN
* ✅ Subqueries

---

## 💻 Technologies Used

* **MySQL**
* **MySQL Workbench**
* **Standard SQL**

---

## 📁 Project Structure

```text
University-Management-System/
│
├── database/
│   ├── schema.sql          # Database and table creation
│   ├── insert_data.sql     # Sample data
│   └── queries.sql         # SQL queries and challenges
│
├── diagrams/
│   └── erd.png             # Entity Relationship Diagram
│
│
└── README.md
```

---

## 📊 SQL Concepts Demonstrated

* Data Definition Language (DDL)
* Data Manipulation Language (DML)
* Constraints
* Relational Database Design
* Joins
* Aggregate Functions
* Grouping & Filtering
* Nested Queries
* Data Analysis with SQL

---

## 📚 Learning Outcomes

Through this project, I gained practical experience in:

* Designing relational databases
* Building normalized database structures
* Implementing relationships using keys
* Writing efficient SQL queries
* Retrieving and analysing data using joins and aggregate functions
* Applying SQL concepts to a real-world database scenario

---

## 🔮 Future Improvements

* Views
* Stored Procedures
* Triggers
* Indexes
* Transactions
* User Roles & Permissions

---

## 👨‍💻 Author

**Yassin Tarek**

Computer Engineering Student | Backend & Database Enthusiast

Currently building a strong portfolio in **Networking, Databases, and Backend Development**.

---

## ⭐ Repository Goal

This project is part of my journey to build a professional database portfolio by creating practical SQL projects that demonstrate real-world database design and querying skills.
