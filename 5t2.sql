select i.full_name, count(c.course_id) as course_count
from instructor i
join course c on i.instructor_id = c.instructor_id
group by i.full_name;

select c.course_name, count(e.student_id) * c.price as total_revenue
from course c
join enrollment e on c.course_id = e.course_id
group by c.course_id, c.course_name, c.price;

select s.full_name, count(e.course_id) as subject_count
from student s
join enrollment e on s.student_id = e.student_id
group by s.student_id, s.full_name, e.semester
having count(e.course_id) >= 3;

select c.course_name, avg(e.grade) as average_grade
from course c
join enrollment e on c.course_id = e.course_id
group by c.course_id, c.course_name
having avg(e.grade) < 5.0;