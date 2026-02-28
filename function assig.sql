Create database Functions;
Use Functions;

CREATE TABLE Student_Performance(
student_id INT PRIMARY KEY,
name varchar(50),
course varchar(30),
score int,
attendance int,
mentor varchar(50),
join_date date,
city varchar(50));

Insert INTO Student_Performance
(student_id, name, course, score, attendance, mentor, join_date, city)
VALUES
(101, 'Aarav Mehta', 'Data Science', 88, 92, 'Dr. Sharma', '2023-06-12', 'Mumbai'),
(102, 'Riya Singh', 'Data Science', 76, 85, 'Dr. Sharma', '2023-07-01', 'Delhi'),
(103, 'Kabir Khanna', 'Python', 91, 96, 'Ms. Nair', '2023-06-20', 'Mumbai'),
(104, 'Tanvi Patel', 'SQL', 84, 89, 'Mr. Iyer', '2023-05-30', 'Bengaluru'),
(105, 'Ayesha Khan', 'Python', 67, 81, 'Ms. Nair', '2023-07-10', 'Hyderabad'),
(106, 'Dev Sharma', 'SQL', 73, 78, 'Mr. Iyer', '2023-05-28', 'Pune'),
(107, 'Arjun Verma', 'Tableau', 95, 98, 'Ms. Kapoor', '2023-06-15', 'Delhi'),
(108, 'Meera Pillai', 'Tableau', 82, 87, 'Ms. Kapoor', '2023-06-18', 'Kochi'),
(109, 'Nikhil Rao', 'Data Science', 79, 82, 'Dr. Sharma', '2023-07-05', 'Chennai'),
(110, 'Priya Desai', 'SQL', 92, 94, 'Mr. Iyer', '2023-05-27', 'Bengaluru'),
(111, 'Siddharth Jain', 'Python', 85, 90, 'Ms. Nair', '2023-07-02', 'Mumbai'),
(112, 'Sneha Kulkarni', 'Tableau', 74, 83, 'Ms. Kapoor', '2023-06-10', 'Pune'),
(113, 'Rohan Gupta', 'SQL', 89, 91, 'Mr. Iyer', '2023-05-25', 'Delhi'),
(114, 'Ishita Joshi', 'Data Science', 93, 97, 'Dr. Sharma', '2023-06-25', 'Bengaluru'),
(115, 'Yuvraj Rao', 'Python', 71, 84, 'Ms. Nair', '2023-07-12', 'Hyderabad');

select * from Student_Performance;

##Question 1: Create a ranking of students based on score(highest first). 
SELECT
student_id,name,course,score,
Rank() over(Order by score desc) as rank_position
from student_performance;

##Question2: Show each student's score and the previous student's score(based on score order). 
Select
student_id,name,score,
LAG(score) over(order by score desc) as previous_score
from student_Performance;

##Question3: Convert all students names to uppercase and extract the month name from join_date. 
SELECT
upper(name) as student_name,
MONTHNAME(join_date) as join_month
from student_performance;

##Question4: Show each student's name and the next student's attendance(ordered by attendance). 
Select
name,attendance,
LEAD(attendance) OVER(ORDER BY attendance DESC) AS next_student_attendance
from student_performance;

##Question5: Assign students into 4 performance groups using NTILE()
SELECT
name,score,
NTILE(4) OVER(order by score DESC)AS performance_group
FROM Student_Performance;

##Question6: For each course,assign a row number based on attendance(highest first).
Select
course,name,attendance,
ROW_NUMBER() OVER(PARTITION BY course order by attendance desc) as row_num
from student_performance;

##Question7 : Calculate the number of days each student has been enrolled(from join_date to today).(Assume current date='2025-01-01')
Select
name,
datediff('2025-01-01',join_date)AS days_enrolled
from student_performance;

## Question 8 : Format join_date as “Month Year” (e.g., “June 2023”).

SELECT 
    name,
    DATE_FORMAT(join_date, '%M %Y') AS formatted_date
FROM Student_Performance;

## Question 9 : Replace the city ‘Mumbai’ with ‘MUM’ for display purposes.

SELECT 
    name,
    CASE 
        WHEN city = 'Mumbai' THEN 'MUM'
        ELSE city
    END AS display_city
FROM Student_Performance;

## Question 10 : For each course, find the highest score using FIRST_VALUE().

SELECT DISTINCT
    course,
    FIRST_VALUE(score) OVER (PARTITION BY course ORDER BY score DESC) AS highest_score
FROM Student_Performance;
