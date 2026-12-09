-----------------------------------
복수행(다중행) 함수	(집계처리)

COUNT(대상)  -  갯수세기

select *
from emp;

select count(*)
from emp;

COUNT(대상)  -  대상에 따라서 갯수가 계산 (null 제외)
			   * 전체, 기본값(Primary Key, PK - 중복이 없는 유니크값, null이 아닌값 존재)

select 
	count(empno),
	count(ename),
	count(mgr),
	count(comm)
from emp;

select
	count(*)
from emp
where comm is not null;

select
	count(*)
from emp
where comm is null;

-- student 4학년 몇명?
select
	count(*)
from student
where grade = 4;

수치집계
SUM / AVG / MAX / MIN / STDDEV / VARIANCE

select
	empno, ename,
	count(*) -- count는 1행 1열짜리라 같이 출력 불가
from emp;

-- 총 직원수, 잔체급여 합계, 전체 성과금(comm) 합계
select
	count(*), SUM(sal), SUM(comm) -- , comm 불가
from emp;

-- 10, 20 부서에 다니는 사람들만, 총 직원수, 전체급여 합계
select
	count(*), SUM(sal). '1020부서' -- 리터럴값 표시 가능
from emp
where deptno in (10, 20);

select
	count(height),
	count(studno),
	sum(height),
	avg(height),
	max(height),
	min(height),
	stddev(height), -- 표준편차
	variance(height), -- 분산
	avg(weight)
from student


/*--------------------------*/
그룹화 group by

select ...
from ...
where ...
GROUP BY 컬럼대상을 지정(지정된 컬럼으로 그룹지어서 계산)
		* group by에 지정한 컬럼 -> select 조회로 사용 가능
HAVING -- GROUP BY와 세트로 나오는 절
order by ...

-- 학생들 학년별 평균키
SELECT '1학년', AVG(height)
FROM student
where grade = 1
UNION ALL
SELECT '2학년', AVG(height)
FROM student
where grade = 2
UNION ALL
SELECT '3학년', AVG(height)
FROM student
where grade = 3
UNION ALL
SELECT '4학년', AVG(height)
FROM student
where grade = 4;

SELECT grade, AVG(height), COUNT(*), AVG(weight)
FROM student
GROUP BY grade
ORDER BY grade;

select
	studno, count(*)
from student
group by studno; -- studno는 PK값이라 하나씩만 나온다

-- 1, 2, 3학년만 학년별 평균키. 학년기준 내림차순 정렬
select grade, AVG(height)
from student
where grade in (1, 2, 3)
group by grade
order by grade desc;

emp
1) 급여가 2000 이상인 직원들 대상, 부서별 평균급여
2) 부서별 평균 급여가 2000이상인 부서의 부서별 평균급여

1)
select 
	deptno, avg(sal)
from emp
where sal >= 2000
group by deptno;

2)
select
	deptno, avg(sal)
from emp
-- where avg(sal) >= 2000	-	group by 및 집계함수 결과는 where에서 비교 불가능
group by deptno
having avg(sal) >= 2000; -- group by 집계 결과 조회 -> 조건  -  having 절에서 가능

student
학생 학년별 평균 몸무게
평균 몸무게가 65키로 이상만
select grade, avg(weight)
from student
-- where weight >= 65 -- 불가능
group by grade
having avg(weight) >= 65;


student
4학년을 제외하고
학생 학년별 평균 몸무게
평균 몸무게가 65키로 이상만
학년별 오름차순 정렬
select grade, avg(weight)
from student
where grade <> 4
group by grade
having avg(weight) >= 65
order by grade;

select
	job, avg(sal)
from emp
group by job;

select
	deptno, job, avg(sal)
from emp
group by deptno, job
order by job, deptno desc;