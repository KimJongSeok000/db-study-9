/*******************/
서브 쿼리(Sub-Query)

SELECT	(쿼리 : 스칼라 서브쿼리)
FROM	(쿼리 : 인라인 뷰)
WHERE	(쿼리 : 서브쿼리)
;

SELECT * FROM emp;

-- 20번 부서 사람들만 조회
SELECT * FROM emp
where deptno = 20;

-- 사번이 7844인 사원과 같은 부서 사람들 조회
SELECT * FROM emp
where deptno = 30;

SELECT * FROM emp
where deptno = (SELECT deptno
				FROM emp
				where empno = 7844);

--------------------------------
select * from emp2;
select * from dept2;

-- 포항 사무실에서 일하는 직원 목록

-- JOIN
SELECT *
from emp2 e, dept2 d
where e.deptno = d.dcode
and d.area = 'Pohang Main Office';

-- 서브쿼리
select *
from emp2
where deptno IN (select dcode 
				from dept2
				where area = 'Pohang Main Office');

select dcode
from dept2
where area = 'Pohang Main Office';

-- 포항 사무실에서 일하는 직원 목록 조회 + 0001번 부서를 제외하고
select *
from emp2
where deptno IN (select dcode 
				from dept2
				where area = 'Pohang Main Office')
and deptno <> '0001';

select *
from emp2
where deptno IN (select dcode 
				from dept2
				where area = 'Pohang Main Office'
				and dcode != '0001');

---------------------------------------------------
select *
from emp2
where deptno IN (select dcode
				from dept2
				where area = 'Pohang Main Office'
				and dcode = deptno);

select *
from emp2
where EXISTS (select dcode  -- 서브 쿼리 실행 할 때 있는가 없는가 판단. 있으면 조회, 없으면 pass
			from dept2
			where area = 'Pohang Main Office'
			and dcode = deptno);

select *
from emp2 e2
where EXISTS (select dcode
			from dept2
			where area = 'Pohang Main Office'
			and dcode = e2.deptno); -- 같은 이름의 컬럼이 있을 시 별칭 지정
----------------------------------------------------------------------
student

select * from student;

-- 학번 9513 학생의 키보다 작은 학생들 조회
select height
from student
where studno = 9513;

select *
from student
where height < (select height
				from student
				where studno = 9513);

-- 2학년 중 제일 많이 나가는 몸무게보다, 전체학생들 중 이보다 더 많이 나가는 학생조회
select *
from student
where weight > (select max(weight)
				from student
				where grade = 2);

select max(weight)
from student
where grade = 2;

------------------------------------------
ANY
ALL

-- 학년별로 몸무게가 제일 많이 나가는 학생
select grade, max(weight)
from student
group by grade;

select *
from student
where weight <ALL (select max(weight)
					from student
					group by grade);

비교군 < ANY (58 81 83 82)	< 83
비교군 < ALL (58 81 83 82)	< 58
비교군 > ANY (58 81 83 82)	> 58
비교군 > ALL (58 81 83 82)	> 83

-- 서브쿼리 결과
-- 내부에 존재하는가 EXISTS	단일, 다중 모두 적용가능
-- 단일행 비교	= < > IN 
-- 다중행 비교 IN, NOT IN, >ANY ALL
-- 다중 컬럼 비교 (칼럼수에 맞춰서) = IN ...

-------------------------------------------------------
-- 각 학년별로 몸무게가 제일 많이 나가는 학생
select *
from student
where weight IN (select max(weight)
					from student
					group by grade);

select *
from student
where (grade, weight) IN (select grade, max(weight)
						from student
						group by grade); -- 컬럼 수 맞추기, 학년 + 몸무게 동시 적용비교

--------------------------------------------------
emp2 기준 전체 평균 급여보다 많이 받는 직원들 조회

select *
from emp2
where pay > (select AVG(pay)
				from emp2);
--------------------------------------------------
emp2 특정 사람의 포지션의 평균 급여
'AL Pacino' or 19960101

select position
from emp2
where empno = 19960101;
-- where name = 'AL Pacino;

select ROUND(AVG(pay))
from emp2
where position = (select position
					from emp2
					where empno = 19960101);

-- emp2 기존 각자 자기 자신의 직급(position)의 평균 급여보다 많이 받는 직원
select *
from emp2 A
where pay > (select ROUND(AVG(pay))
			from emp2 B
			where B.position = A.position);
			--  where position = 각자의 포지션
select ROUND(AVG(pay))
			from emp2 B
			where B.position = 'Section head';

-- emp2 기준 자신과 같은 고용형태(emp_type)의 평균 급여보다 적게 받는 직원
select *
from emp2 A
where pay < (select AVG(pay)
			from emp2 B
			where B.emp_type = A.emp_type);

select AVG(pay)
			from emp2 B
			where B.emp_type = 'Perment employee';
-----------------------------------------------------------

사원이름 부서번호 부서이름
select * from emp2;
select * from dept2;

-- JOIN
select e.name, e.deptno, d.dname
from emp2 e, dept2 d
where e.deptno = d.dcode;

select e.name, e.deptno ,(select dname
							from dept2
							where dcode = e.deptno)
from emp2 e;

select dname
from dept2
where dcode = '1004';

-- 날짜, 상품코드, 상품명
select * from panmae;
select * from product;

-- JOIN
select pm.p_date, pm.p_code, pd.p_name
from panmae pm, product pd
where pm.p_code = pd.p_code;

-- subquery
select p_date, p_code, (select p_name
						from product pd
						where pm.p_code = pd.p_code)
from panmae pm;

-------------------------------
-- from
select empno, ename, job, sal, comm
from emp;

select empno, ename, job--, sal, comm	from 절 끝에 속해있는 select 결과를 테이블(뷰)로 간주
from (
	select empno, ename, job
	from emp);

select
	-- empno, ename,
	enum, emp_name
	job
from (
	select		-- 컬럼 별칭 설정시 외부에서 조회할때 별칭을 컬럼명으로 인식
		empno enum,
		ename emp_name,
		job
	from emp
	);

select *
from (
	select e.name, e.deptno, d.dname
	from emp2 e, dept2 d
	where e.deptno = d.dcode);

-- emp2 기준 자신과 같은 고용형태(emp_type)의 평균 급여보다 적게 받는 직원
select emp_type, TRUNC(AVG(pay)) avg_pay
from emp2
group by emp_type;

select *
from
	emp2 A, (select emp_type, TRUNC(AVG(pay)) avg_pay
				from emp2
				group by emp_type) B
where A.emp_type = B.emp_type
AND A.pay < B.avg_pay

-- emp2 내 pay 내 emp_type 평균급여
select name, pay, emp_type, (select AVG(pay)
								from emp2
								where emp_type = A.emp_type)
from emp2 A;