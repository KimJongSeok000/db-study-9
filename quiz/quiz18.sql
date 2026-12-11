1.
student , department
이름이 'Anthony Hopkins' 인 학생과 1전공이 동일한 학생들의 정보 (이름, 학과번호, 학과이름) 출력하기.

select * from student;
select * from department;

select s.name, s.deptno1, -- s. 안붙여도 무방한 상황
							(select d.dname
							from department d
							where d.deptno = s.deptno1)
from student s
where s.deptno1 IN (select deptno1
					from student
					where name = 'Anthony Hopkins');

-- 강의내용
select name, deptno1, d.dname
from student s, department d
where deptno1 = (select deptno1
				from student
				where name = 'Anthony Hopkins');

select name, deptno1, d.dname
from student s, department d
where deptno1 = (select deptno1
				from student
				where name = 'Anthony Hopkins')
and s.deptno1 = d.deptno;


2.
professor, department 테이블 활용. 이름이 'Meg Ryan' 인 교수보다 나중에 입사한 사람의 이름, 입사일, 학과명 을 출력하세요.

select * from professor;
select p.name, p.hiredate, (select d.dname
							from department d
							where d.deptno = p.deptno)
from professor p
where hiredate > (select hiredate
					from professor
					where name = 'Meg Ryan');

-- 강의 내용
select name, hiredate, (select dname from department where deptno = p.deptno)
from professor p
where hiredate > (select hiredate
					from professor
					where name = 'Meg Ryan');

select name, hiredate, d.deptno
from professor p, department d
where hiredate > (select hiredate
					from professor
					where name = 'Meg Ryan')
and p.deptno = d.deptno;


3.
student 테이블, 1전공이 201번 학과의 평균 몸무게보다 몸무게가 많이 나가는 학생들의 이름과 몸무게 출력하세요.

select name, weight
from student
where weight > (select avg(weight)
				from student
				where deptno1 = 201);

-- 강의내용
select name, weight
from student
where weight > (select AVG(weight)
				from student
				where deptno1 = 201)
order by weight;

4.
--emp2, dept2 테이블을 참고하여,
근무지역이 포항인 모든 사원들의 사번, 이름, 부서번호 출력하기!!

select * from emp2;
select * from dept2;

select empno, name, deptno
from emp2
where deptno IN (select dcode
				from dept2
				where area = 'Pohang Main Office');

-- 강의내용
select e.empno, e.name, e.deptno
from emp2 e, dept2 d
where e.deptno = d.dcode
and d.area = 'Pohang Main Office';

select empno, name, deptno
from emp2
where deptno IN (select dcode
				from dept2
				where area = 'Pohang Main Office');

select *
from emp2 e, (select *
				from dept2
				where area = 'Pohang Main Office') d
where e.deptno = d.dcode;