/*-----------------------------*/
기타 복수행 함수

내역 집계(소계)

-- emp 부서와 직업별 평균 급여와 사원수
select 
	deptno, job, avg(sal), count(*)
from emp
group by deptno, job
union all
select 
	deptno, null, avg(sal), count(*)
from emp
group by deptno
union all
select 
	null, null, avg(sal), count(*)
from emp
-- order by 1, 2;
order by deptno, job;

--------------------
group by ROLLUP

group by ROLLUP(deptno, job)
1) group by deptno, job 집계
2) group by deptno 집계
3) 전체 집계

select deptno, job, avg(sal) 평균급여, count(*) 사원수
from emp
group by ROLLUP(deptno, job)
order by 1, 2;

group by ROLLUP(job, deptno)
group by job, deptno
group by job
()

group by ROLLUP(job, deptno, empno)
group by job, deptno, empno
group by job, deptno
group by job
()

select deptno, job, avg(sal) 평균급여, count(*) 사원수
from emp
group by ROLLUP((deptno, job))
order by 1, 2;

group by ROLLUP((deptno, job))
group by (deptno, job)
()

group by ROLLUP(job, (deptno, empno))
group by job, (deptno, empno)
group by job

select deptno, job, avg(sal) 평균급여, count(*) 사원수
from emp
group by CUBE(deptno, job)
order by 1, 2;

-- ROLLUP/CUBE 차이
ROLLUP
1)deptno, job
2)deptno
4) ()

CUBE
1)deptno, job
2)deptno
3)		, job
4) ()


/****************************************************/
순위 RANK() OVER(order by 정렬기준)
그룹단위 그룹내 순위 RANK() OVER(partition by 그룹기준 order by 정렬기준)

DENSE_RANK()

select
	ename,
	sal
from emp
order by sal desc;

select
	ename,
	sal,
	RANK() OVER(order by sal) "급여 낮은 순위",
	RANK() OVER(order by sal desc) "급여 높은 순위",
	DENSE_RANK() OVER(order by sal desc) "급여 높은 순위"
from emp;

select
	name,
	height,
	rank() over(order by height desc),
	DENSE_rank() over(order by height desc),
	height,
	grade,
	rank() over(partition by grade order by height desc)
from student
order by grade;