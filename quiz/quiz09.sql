-- 주석이 강의영역

1.
Professor 테이블에서 201번 학과 교수들의 이름과 급여, bonus , 총 연봉을 아래와 같이 출력하세요.
단 총 연봉은 (pay*12+bonus) 로 계산하고 bonus 가 없는 교수는 0으로 계산하세요.
select * from professor;
select
	profno, name, pay, bonus,
	CASE
		when bonus is null then to_char(pay*12, 'fm999,999')
		WHEN bonus IS NOT null THEN to_char(pay*12+bonus, 'fm999,999')
		-- ELSE pay*12+bonus
		END "TOTAL",
	-- pay*12+bonus,
	-- pay*12+coalesce(bonus, 0) total,
	-- to_char(pay*12+coalesce(bonus, 0), '999,999') total,
	-- pay*12+ case when bonus is null then 0 else bonus end
from professor
where deptno = 201;


2.
아래 화면과 같이 emp 테이블에서 deptno 가 30 번인 사원들을 조회하여 comm 값이 있을 경우 'Exist' 을 출력하고 comm 값이 null 일 경우 'NULL' 을 출력하세요.
select * from emp;
select
	empno, ename, comm,
	CASE
		WHEN comm is not null THEN 'Exist'
		when comm is null then 'null'
		-- when comm is null then 'null'
		-- else 'Exist'
	end "NVL2"
from emp
where deptno = 30;