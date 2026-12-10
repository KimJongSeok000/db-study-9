1. 학생 테이블 (student) 과 학과 테이블 (department) 테이블을 사용하여 학생이름, 1전공학과번호(deptno1) , 1전공 학과 이름을 출력하세요.

select s.name, s.deptno1, d.dname
from student s, department d
where s.deptno1 = d.deptno;


2. emp2 테이블과 p_grade 테이블을 조회하여
현재 직급이 있는 사원의 이름과 직급, 현재 연봉,
해당 직급의 연봉의 하한금액과
상한 금액을 아래 결과 화면과 같이 출력하세요.

select * from emp2;
select * from p_grade;
select e.name, e.position, to_char(e.pay, '999,999,999') pay,
	to_char(p.s_pay, '999,999,999') "Low pay", to_char(p.e_pay, '999,999,999') "High pay"
from emp2 e left outer join p_grade p
on e.position = p.position
where e.position is not null;

-- 강의내용
select e.name, e.position,
	to_char(e.pay, 'fm999,999,999') pay,
	to_char(p.s_pay, '999,999,999') "LOW PAY",
	to_char(p.e_pay, '999,999,999') "HIGH PAY"
-- from emp2 e, p_grade p
-- where e.position = p.position -- boss 미포함
from emp2 e left outer join p_grade p
on e.position = p.position
where e.position is not null;


3. Emp2 테이블과 p_grade 테이블을 조회하여
사원들의 이름과 나이, 현재 직급 , 예상 직급 을 출력하세요.
예상 직급은 나이로 계산하며 해당 나이가 받아야 하는 직급을 의미합니다.
나이는 '2010-05-30'을 기준으로 하되 가능하면 trunc 로 소수점 이하는 절삭해서 계산하세요.
2010 - 1990 + 1

select e.name, 
	TRUNC(2010 - EXTRACT(YEAR FROM e.birthday) + 1) 한국나이,
	e.position 지금포지션,
	p.position 그나이에맞는포지션
from emp2 e left outer join p_grade p
on TRUNC(2010 - EXTRACT(YEAR FROM e.birthday) + 1) between s_age and e_age
order by 한국나이;

-- 강의내용
select
	e.name,
	2010 - to_char(birthday, 'yyyy')::int +1 나이,
	-- 2010 - extract('year' from birthday) + 1 나이,
	e.position 현재포지션,
	p.position 나이에맞는포지션
from emp2 e, p_grade p
where 2010 - to_char(birthday, 'yyyy')::int +1 between s_age and e_age;

-- 만나이 계산 : 생일 일자까지 계산
select
	birthday,
	'2010-05-30'::date,
	TO_DATE('2010-05-30', 'yyyy-mm-dd'),
	'2010-05-30'::date - birthday,
	('2010-05-30'::date - birthday) / 365.0,
	round('2010-05-30'::date - birthday) / 365.0,
	trunc(('2010-05-30'::date - birthday) / 365.0),
	('2010-05-30'::date - birthday) / 365,
	age('2010-05-30'::date, birthday),
	extract('year' from age('2010-05-30'::date, birthday))
from emp2;


4 . customer 테이블과 gift 테이블을 Join하여 고객이 자기 포인트보다 낮은 포인트의 상품 중 한가지를 선택할 수 있다고 할 때
Notebook 을 선택할 수 있는 고객명과 포인트, 상품명을 출력하세요.
크게 join 후 조건으로 걸러내기

select * from gift;
select * from customer;
select c.gname, c.point, g.gname
from customer c left outer join gift g
on c.point >= g_start
where g.gname = 'Notebook';

-- 강의 내용
select *
from customer c, gift g
where c.point between g.g_start and g.g_end
-- and g.gname = 'Notebook'; 단순 값보단 PK식별자를 쓰는게 좋다
and g.gno = 7;

select c.gname, c.point, g.gname
from customer c, gift g
where c.point >= g.g_start
and g.gno = 7
order by c.gno, g.gno;

-- 편법
select c.gname, c.point, 'Notebook' gname -- g.gname
from customer c, gift g
where c.point between g.g_start and g.g_end
and g.gno >= 7;


5. professor 테이블에서 교수의 번호, 교수이름, 입사일, 자신보다 입사일 빠른 사람 인원수를 출력하세요.
단 자신보다 입사일이 빠른 사람수를 오름차순으로 출력하세요.
아웃터 조인 후 집계(카운트)
rank 가능

select * from professor;
select profno, name, hiredate, rank() over(order by hiredate) - 1 count
from professor;

select p1.profno, p1.name, p1.hiredate, count(p2.profno)
from professor p1 left outer join professor p2
on p1.hiredate > p2.hiredate
group by (p1.profno, p1.name, p1.hiredate)
order by count;

select p1.profno, p1.name, p1.hiredate, p2.profno, p2.name, p2.hiredate
from professor p1 left outer join professor p2
on p1.hiredate > p2.hiredate
order by p1.hiredate; -- 확인용

-- 강의내용
select count(*)
from professor
where hiredate < '1987-01-30';

select 
	p1.profno, p1.name, p1.hiredate,
	p2.profno, p2.name, p2.hiredate
from professor p1, professor p2
where p1.hiredate > p2.hiredate;

select 
	p1.profno, p1.name, p1.hiredate, count(*) -- group by 기준이 PK(기준값)인 경우, 그에 종속된 컬럼 select 가능
from professor p1, professor p2
where p1.hiredate > p2.hiredate
group by p1.profno --, p1.name, p1.hiredate
order by p1.hiredate;

select 
	p1.profno, p1.name, p1.hiredate, count(*)
from professor p1, professor p2
where p1.hiredate > p2.hiredate
group by p1.profno, p1.name, p1.hiredate
order by p1.hiredate;

select 
	p1.profno, p1.name, p1.hiredate,
	p2.profno, p2.name, p2.hiredate
from professor p1 left outer join professor p2
on p1.hiredate > p2.hiredate;

select 
	p1.profno, p1.name, p1.hiredate, count(p2.profno)
from professor p1 left outer join professor p2
on p1.hiredate > p2.hiredate
group by p1.profno, p1.name, p1.hiredate
order by p1.hiredate;

select
	profno, name, hiredate,
	RANK() OVER(order by hiredate) - 1 "COUNT"
from professor;


6. emp 테이블에서 사원번호,
사원이름, 입사일, 자신보다 먼저 입사한 사람 인원수를 출력하세요. 단 자신보다 입사일이 빠른 사람수를 오름차순으로 출력하세요.

select * from emp;
select empno, ename, hiredate, rank() over(order by hiredate) - 1 count
from emp;

select e1.empno, e1.ename, e1.hiredate, count(e2.empno)
from emp e1 left outer join emp e2
on e1.hiredate > e2.hiredate
group by (e1.empno, e1.ename, e1.hiredate)
order by count;

-- 강의내용
select *
from emp;

select empno, ename, hiredate,
rank() over(order by hiredate) - 1 "COUNT"
from emp;

select e1.empno, e1.ename, e1.hiredate, count(e2.empno)
from emp e1 left outer join emp e2
on e1.hiredate > e2.hiredate
group by e1.empno, e1.ename, e1.hiredate
order by e1.hiredate;