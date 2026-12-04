/*
퀴즈 1. 기본 SELECT 와 연결 연산자(||)

1.
student 테이블에서 학생의 이름(name), 아이디(id), 몸무게(weight)를 조회하세요.
이어서 세 컬럼을 연결 연산자로 이어 붙여 아래 형식으로 한 컬럼에 출력하세요.
컬럼 제목은 ID AND WEIGHT 로 하세요.

형식 : 이름's ID : 아이디, WEIGHT is 몸무게Kg
예 : (이름)'s ID : (아이디), WEIGHT is (몸무게)Kg
*/

select * from student;
select name, id, weight from student;
select name || '''s ' ||
	'ID : ' || id ||
	',WEIGHT is ' || weight
	|| 'kg' AS "ID AND WEIGHT"
from student;

-- 강의영역
select
	name || '''s ID : ' || id || ', WEIGHT is ' || weight || 'kg' AS "ID AND WEIGHT"
from student;


/*
2.
emp 테이블에서 사원 이름(ename)과 직업(job)을 조회하세요.
이어서 아래 형식으로 한 컬럼에 출력하세요.
컬럼 제목은 NAME AND JOB 으로 하세요.

형식 : 이름(직업) , 이름'직업'
예 : SMITH(CLERK) , SMITH'CLERK'
*/

select * from emp;
select ename, job from emp;
select ename || '(' || job || ') , ' || ename || '''' || job || ''''  "NAME AND JOB"
from emp;

-- 강의영역
select ename || '(' || job || ')'|| ' , ' || ename || '''' || job || '''' AS "NAME AND JOB"
from emp;


/*
3.
emp 테이블에서 사원 이름(ename)과 급여(sal)를 아래 형식으로 한 컬럼에 출력하세요.
컬럼 제목은 Name and Sal 로 하세요.

형식 : 이름's sal is $급여
예 : SMITH's sal is $800

힌트
- 문자열 안에 작은따옴표(')를 넣으려면 '' 처럼 두 번 씁니다. 예) '''s' → 's
- 컬럼 제목에 띄어쓰기나 대소문자를 그대로 살리려면 큰따옴표로 감쌉니다. 예) AS "Name and Sal"
*/

select ename, sal from emp;
select ename || '''s ' || 'sal is $' || sal AS "Name and Sal"
from emp;

-- 강의영역
select * from emp;
select ename || '''s sal is $' || sal AS "Name and Sal"
from emp;