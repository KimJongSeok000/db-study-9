
--emp 전체 sal 급여 평균
select avg(sal) "emp 전체 급여 평균",
	round(avg(sal), 2), -- 반올림
	trunc(avg(sal), 2) -- 버림
from emp;

--emp 30번부서사람들 평균급여
select avg(sal) "30번 부서 평균급여"
from emp
where deptno = 30;

--emp 각부서별 평균 급여
select deptno, avg(sal) "부서별 평균 급여"
from emp
group by deptno;

--emp 각부서별 인원과 평균 급여
select deptno, count(deptno) "부서별 인원", avg(sal) "부서별 평균 급여" -- count(*) 가능
from emp
group by deptno;

--emp 각 직업별 평균 급여
select job, avg(sal) "직업별 평균급여"
from emp
group by job;

--emp 각 직업별 가장 높은 급여 얼마?
select job, max(sal) "직업별 가장 높은 급여"
from emp
group by job;

--emp 각 부서별 가장 높은 급여 얼마?
select deptno, max(sal) "부서별 가장 높은 급여"
from emp
group by deptno;


