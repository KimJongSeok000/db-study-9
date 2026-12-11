
1.
student, department 테이블 활용
학과 이름, 학과별 최대키, 학과별 최대키를 가진 학생들의 이름과 키를 출력 하세요.

select * from student;
select * from department;
SELECT 
    d.dname,
    m.max_height,
    s.name,
    s.height
FROM student s, 
     department d, 
     (SELECT deptno1, MAX(height) max_height FROM student GROUP BY deptno1) m
WHERE s.deptno1 = d.deptno
  AND s.deptno1 = m.deptno1
  AND s.height = m.max_height;

-- 강의내용
select d.dname, s.height max_height, s.name, s.height
from student s, department d
where (deptno1, height) in (select deptno1, max(height)
							from student
							group by deptno1)
and s.deptno1 = d.deptno;

select D.dname, B.max_height, A.name, A.height
from student A, (select deptno1, max(height) max_height
							from student
							group by deptno1) B, department D
where A.deptno1 = B.deptno1
and A.height = B.max_height
and A.deptno1 = D.deptno;


2.
student 테이블에서 학생의 키가 동일 학년의 평균 키 보다 큰 학생들의 학년과 이름과 키,
해당 학년의 평균 키를 출력 하세요.

select s.grade, name, height, a.avg_height
from student s, (select grade, round(avg(height), 2) avg_height from student group by grade) a
where s.grade = a.grade	
and height > a.avg_height;

-- 강의내용
select A.grade, A.name, A.height, B.avg_height
from student A, (select grade, AVG(height) avg_height
				from student
				group by grade) B
where A.grade = B.grade
and A.height > B.avg_height
order by grade;

select A.grade, A.name, A.height, (select avg(height)
									from student B
									where B.grade = A.grade) avg_height
from student A
where A.height > (select avg(height)
					from student B
					where B.grade = A.grade)
order by grade;