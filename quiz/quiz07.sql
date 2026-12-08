
-- 1.
-- Student 테이블의 birthday 컬럼을 사용하여 생일이 1월인 학생의 이름과 birthday 를 출력하세요.
select
	name, birthday,
	substr(birthday::text, 6, 2),
	to_char(birthday, 'mm'), -- 문자
	extract('month' from birthday) -- 숫자
from student
where TO_CHAR(birthday, 'mm') = '01'
-- where extract('month' from birthday) = 1;

-- 2.
-- emp 테이블의 hiredate 컬럼을 사용하여 입사일이 1,2,3 월인 사람들의 사번과 이름, 입사일을 출력하세요.
select
	empno, ename, hiredate
from emp
where TO_CHAR(hiredate, 'mm') in ('01', '02', '03')
-- where extract('month' from hiredate) in (1, 2, 3);