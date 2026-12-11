-- 서브쿼리2

행번호 : ROW_NUMBER() OVER()
행번호 : ROW_NUMBER() OVER(order by 기준)

select 
	ROW_NUMBER() OVER() row_number,
	studno,
	name
from student
where row_number < 5;
-- 오류:  "row_number" 이름의 칼럼은 없습니다
-- from -> where -> select -> order by 순으로 작업된다.

select *
from (
	select
	ROW_NUMBER() OVER() row_number,
	studno,
	name
	from student)
where row_number < 5;

select 
	ROW_NUMBER() OVER() row_number,
	studno,
	name
from student
limit 5; -- LIMIT - 몇개만 자른다

select 
	ROW_NUMBER() OVER(order by height) row_number,
	studno,
	name,
	height
from student
limit 5;

select 
	ROW_NUMBER() OVER(order by height) row_number,
	studno,
	name,
	height
from student
LIMIT 5 OFFSET 5;	-- LIMIT 5개 제한, OFFSET 5개 건너뛰기 - 페이징

-- 페이징 공식 LIMIT는 한 페이지에 보여줄 갯수 OFFSET(페이지 번호 - 1) * 한 페이지에 보여줄 갯수
					-- 10							1		- 1     * 	10
					-- 10							2		- 1		*   10
					-- 10							3		- 1		*   10

-- 학생들을 3명씩 한팀으로만들고 팀별로 조회
select *
from (
	select 
	ROW_NUMBER() OVER() row_number,
	CEIL(ROW_NUMBER() OVER() / 3.0) team,
	studno,
	name,
	height
	from student)
where team = 3

/*-----------------------------------------*/
group by 집계 + subquery

부서별로 최대급여
이름, 급여, 부서, 부서별 최대급여

select ename, sal, deptno, max(sal) -- name, pay 집계기준도 아니고 집계결과+일반컬럼을 같이 조회할 수 없다
from emp
group by deptno, ename; -- 목적에 맞는 그룹화가 아님

select A.ename, A.sal, A.deptno, B.max_sal
from emp A, (select deptno, max(sal) max_sal
				from emp
				group by deptno) B
where A.deptno = B.deptno;

select A.ename, A.sal, A.deptno, (select MAX(sal)
								from emp B
								where B.deptno = A.deptno) AS "max_sal"
from emp A;

부서번호, 부서이름, 부서별최대급여
select * from emp;
select * from dept;

select deptno, MAX(sal)
from emp
group by deptno

-- join
select A.deptno, A.dname, B.max_sal
from dept A, (select deptno, MAX(sal) max_sal
			from emp
			group by deptno) B
where A.deptno = B.deptno;

-- subquery
select deptno, MAX(sal) max_sal, (select dname from dept where deptno = e.deptno)
			from emp e
			group by deptno;

select deptno, dname, MAX(sal)
from (
	select e.deptno, d.dname, e.sal
	from emp e, dept d
	where e.deptno = d.deptno)
group by deptno, dname;





