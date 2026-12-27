CREATE DATABASE StudentDB;

USE StudentDB;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    Department VARCHAR(30),
    Marks INT,
    City VARCHAR(30),
    CourseFee INT
);

INSERT INTO Students VALUES
(1, 'Ashina.M', 22, 'Female', 'Computer Science', 85, 'Calicut', 25000),
(2, 'Fuaad Saneen S', 21, 'Male', 'Commerce', 78, 'Calicut', 20000),
(3, 'ARDRA A.P', 21, 'Female', 'Computer Science', 65, 'Thrissur', 25000),
(4, 'MUHAMMED SHEMIL', 20, 'Male', 'Mathematics', 92, 'Calicut', 18000),
(5, 'Fathimath Hadiya PM', 22, 'Female', 'Commerce', 55, 'Calicut', 20000),
(6, 'Fazim.p', 21, 'Male', 'Computer Science', 88, 'Kannur', 25000),
(7, 'ANCHANA K S', 21, 'Female', 'Mathematics', 72, 'Thrissur', 18000),
(8, 'Aswathi Mahesh', 22, 'Female', 'Commerce', 95, 'Kannur', 20000),
(9, 'Muhammad Adhil', 23, 'Male', 'Computer Science', 45, 'Calicut', 25000),
(10, 'Rinshan', 20, 'Male', 'Mathematics', 81, 'Calicut', 18000),
(11, 'Shibila Latheef', 21, 'Female', 'Commerce', 68, 'Kannur', 20000),
(12, 'Hajira Ismail', 22, 'Female', 'Computer Science', 90, 'Thrissur', 25000),
(13, 'Muhammed Shafeeq', 22, 'Male', 'Mathematics', 76, 'Calicut', 18000),
(14, 'Ziya Fathima', 21, 'Female', 'Commerce', 83, 'Kannur', 20000),
(15, 'Shadha Shamseer', 23, 'Female', 'Computer Science', 59, 'Kannur', 25000);


#Part A – Basic SELECT
#1. Display all the records from the Students table.
select *from  Students;
#2. Display only the names of all students.
select StudentName from  Students;
#3. Display the StudentName and Age of all students.
select StudentName,Age from  Students;
#4. Display the StudentName and Department of all students.
select StudentName,Department from  Students;
#5. Display the StudentName, City and Marks of all students.
select StudentName,City,Marks from  Students;
#6. Display the StudentName and CourseFee of all students.
select StudentName,Coursefee from  Students;

#Part B – Simple WHERE Filtering
#7. Display all students who belong to the Computer Science department.
select * from Students where Department="Computer Science";
#8. Display students who are from Kochi.
select * from Students where City="Kochi";
#9. Display students who scored more than 80 marks.
select * from Students where Marks>80;
#10. Display students whose age is 22.
select * from Students where Age=22;
#11. Display students who belong to the Commerce department.
select * from Students where Department="Commerce";
#12. Display students who scored less than 60 marks.
select * from Students where Marks<60;
#13. Display students who are from Calicut.
select * from Students where City="Calicut";
#14. Display students whose course fee is 25,000.
select * from Students where Coursefee=25000;

#Part C – Selecting Specific Columns with WHERE
#15. Display only StudentName and Marks of students who scored more than 75.
select StudentName,Marks from Students where Marks>75;
#16. Display StudentName and City of students who are from Kochi.
select StudentName,City from Students where City="Kochi";
#17. Display StudentName and Age of students who are older than 21.
select StudentName,Age from Students where Age>21;
#18. Display StudentName and Department of students who belong to Mathematics.
select StudentName,Department from Students where Department="Mathematics";
#19. Display StudentName and CourseFee of students whose course fee is 20,000.
select StudentName,Coursefee from Students where Coursefee=20000;
#20. Display StudentName and Marks of students who scored less than 70.
select StudentName,Marks from Students where Marks<70;
#21. Display StudentName, Department and Marks of students who belong to Computer Science.
select StudentName,Department,Marks from Students where Department="Computer Science";


#Part D – Multiple Conditions (AND / OR)
#22. Display students who belong to Computer Science and scored more than 80 marks.
select * from Students where Department ="Computer Science" and Marks>80;
#23. Display students who are from Kochi and are older than 21.
select * from Students where City ="kochi" and Age>21;
#24. Display female students who scored more than 85 marks.
select * from Students where Gender ="Female" and Marks>85;
#25. Display students who belong to Commerce or Mathematics.
select * from Students where Department ="Commerce" or Department ="Mathematics";
#26. Display students who scored more than 80 marks and are from Thrissur.
select * from Students where City ="Thrissur" and Marks>80;
#27. Display male students who belong to Computer Science.
select * from Students where Gender ="male" and Department ="Computer Science";
#28. Display students who are from Calicut or Kannur.
select * from Students where City ="Calicut" or City="Kannur";
#29. Display students whose age is greater than 21 and marks are less than 80.
select * from Students where Marks<80 and Age>21;
#30. Display female students who are from Kochi or Thrissur.
select * from Students where Gender="female" and (City ="Kochi" or City="Thrissur");
