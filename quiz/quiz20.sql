
1. professor 테이블과 department 테이블을 조회하여 각 학과별로 입사일이 가장 오래된 교수의
교수번호와 이름, 학과명을 출력하세요
(입사일 순으로 오름차순 정렬)

select * from professor;
select * from department;
select profno, name, (select dname from department where p.deptno = deptno)
from professor p
where (deptno, hiredate) in (select deptno, min(hiredate) from professor group by deptno)
order by hiredate;

-- 강의내용
select deptno, min(hiredate)
from professor
group by deptno

select profno, deptno, (select dname from department where deptno = p.deptno)
from professor p
where (deptno, hiredate) IN (select deptno, min(hiredate)
							from professor
							group by deptno)
order by hiredate;

select profno, p.deptno, d.dname
from professor p, department d
where (p.deptno, hiredate) IN (select deptno, min(hiredate)
							from professor
							group by deptno)
AND p.deptno = d.deptno
order by hiredate;

select *
from professor p1, (select deptno, min(hiredate) min_hiredate
					from professor
					group by deptno) p2
where p1.deptno = p2.deptno
and p1.hiredate = p2.min_hiredate
order by hiredate;

select *
from (
		select
		profno,
		name,
		deptno,
		hiredate,
		RANK() OVER(partition by deptno order by hiredate) rank
		from professor)
where rank = 1
order by hiredate;



2. emp2 테이블 조회하여 직급별로 해당 직급에서 최대 연봉을 받는 직원의 이름과 직급, 연봉을 출력하세요
(연봉순으로 오름차순 정렬)

select * from emp2;
select name, position, pay
from emp2 e
where (position, pay) in (select position, max(pay) from emp2 group by position)
and position is not null
order by pay;

-- 강의내용
select name, position, pay
from emp2
where (position, pay) IN (select position, MAX(pay)
							from emp2
							group by position)
order by pay;


