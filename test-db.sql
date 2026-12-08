
--1.급여가 2000을 초과하는 사원의 사원명, 급여, 부서이름을 조회하세요
select
	ename, sal, dname
from emp, dept
where sal > 2000;

--2.급여가 1000이상 3000이하인 사원의 사원명, 급여, 급여등급을 조회하세요.
select
	ename, sal, grade
from emp, salgrade
where sal >= 1000 AND sal <= 3000;

--3.입사일이 빠른 순으로 사원명, 입사일, 부서이름을 출력하세요.
select
	ename, hiredate, dname
from emp, dept
order by hiredate;

--4.급여 등급이 3 이상인 사원만 사원명, 부서이름, 급여, 급여등급을 급여기준 내림차순으로 정렬하세요.
select
	ename, dname, sal, grade
from emp, dept, salgrade
where grade >= 3
order by sal desc;

--5.각 부서별 평균급여보다 높은 사원만 사원명, 부서이름, 급여, 평균급여를 부서이름 오름차순, 급여 내림차순으로 정렬하세요.
with sal_avg AS ( select avg(sal) AVG from emp )
select
	ename, dname, sal, round(a.AVG, 3) "avg sal"
from emp, dept
cross join sal_avg a
where sal > a.AVG
order by dname, sal desc;