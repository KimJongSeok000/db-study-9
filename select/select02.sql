--select 컬럼 from 테이블'

조건 WHERE 절
필터링 가능

SELECT ...
FROM ...
WHERE ...

select * from emp;
select * from emp where empno = 7369;
select * -- 전체컬럼 조회
from emp -- emp 테이블에서
where sal >2500; -- sal 값이 2500보다 큰 경우

select ename -- 이름을 조회
from emp -- emp 테이블에서
where sal >2500; -- sal 값이 2500보다 큰 경우

select *
from emp
where job = 'SALESMAN'; -- 문자열은 '' 사용

-- 부서번호가 10번인 사원들의 정보 조회
select *
from emp
where deptno = 10;

-- 부서번호가 10번이 아닌 사원들의 정보
-- 10번 부서가 아닌 다른 부서 사람들의 정보
select *
from emp
-- where deptno != 10;
where deptno <> 10;

-- AND OR
select *
from student
where weight >= 55; -- 몸무게 55kg 이상

select *
from student
where weight BETWEEN 55 AND 70; -- 55<=대상<=70
-- where weight >= 55 AND weight <=70;

-- student 학생 테이블 1~3학년만 조회 (1,2,3,4)
select *
from student
-- where grade >= 1 AND grade <=3;
-- where grade BETWEEN 1 AND 3;
-- where grade = 1 OR grade = 2 OR grade = 3;
-- where grade <> 4;
-- where grade != 4;
where grade IN (1,2,3);

SELECT *
FROM STUDENT
-- where grade IN (2,4);
-- where grade = 2 OR grade = 4;
-- where grade = 2 AND grade = 4;
where grade NOT IN (1,3);

-- 패턴 검색
LIKE 패턴검색(문자)
	% : 0~n개 아무갯수나
	_ : 해당 위치에 한개

select *
from emp
-- where ename = 'SMITH';
-- where ename LIKE '%M%'; -- 앞뒤 상관없이 M이 들어는가
-- where ename LIKE 'M%'; -- M으로 시작하는가
-- where ename LIKE '%M'; -- M으로 끝나는가
where ename LIKE '__M%'; -- 세번째 자리에 M이 들어가는가

-- 만두 name		name like '%만두%'   -   만두국, 튀김만두, 김치만두국 ...

-- null : 데이터가 없다. 비어있다

select * from emp;
select *
from emp
-- where comm = null; 비교불가
-- where comm is null;
where comm is not null;

-- 날짜비교
미래일 수록 큰 값
과거일 수 록 작은 값

select *
from emp
-- where hiredate = '1981-02-20'; -- YYYY-MM-DD
-- where hiredate = '81/02/20'; -- YY/MM/DD
-- where hiredate <= '1981-04-05';
where hiredate > '1981-04-05';

/**************************/
정렬
기본 조회는 정렬(순서)이 보장되지 않ㄴ은다.
order by
order by 정렬기준컬럼 (ASC(오름차순) | DESC(내림차순))

select *
from emp;

select ...
from ...
where ... -- 없으면 order by가 바로 옴
order by ...

select *
from student
order by name ASC;
-- order by name; ASC 오름차순이 기본값

select *
from student
order by name DESC;

-- 학년 내림차순 정렬 => 이름과 학년만 조회
select name, grade
from student
order by grade desc;

-- 1,2,3학년 학생들만 이름, 학년, 키 정보만 조회. 키 내림차순으로 조회
select name, grade, height
from student
where grade IN (1,2,3)
order by height desc;

select name, grade, height
from student
order by height, grade desc; -- height를 먼저 정렬하고 동일한 값이면 그 다음 grade로 정렬함

select name, grade, height
from student
order by grade desc, height desc; -- grade를 먼저 정렬하고 동일한 값이면 그 다음 height로 정렬함

select *
from student -- date 날짜도 정렬, 오름차순 작은값->큰값
-- order by birthday asc;
order by birthday desc;

-- NULL 정렬
select *
from emp
-- order by comm;
order by comm desc;

select *
from emp
order by comm NULLS FIRST;

select *
from emp
order by comm nulls last;

select *
from emp
where comm is not null
order by comm desc;


