/*------------------*/
집합연선자
조회결과를 집합연산
합집합 UNION (합치면서 중복제거)
	  UNION ALL (전체 다 합치기, 중복제거 안함)
교집합 INTERSECT
차집합 EXCEPT

* 제약조건
1. 컬럼 개수 동일
2. 컬럼 데이터 타입 통일
3. 컬럼명은 상관없음

-- 101번 학과 학생, 102번 학과 학생의 종합 정보 조회
SELECT *
from student
where deptno1 in (101, 102);

SELECT *
from student
where deptno1 = 101
union all
SELECT *
from student
where deptno1 = 102;

-- 101번 학과 + 102번 학과에서는 170넘는 학생만
SELECT *
from student
where deptno1 = 101
union all
SELECT *
from student
where deptno1 = 102 AND height > 170 ;

SELECT *
from student
where deptno1 = 101 OR (deptno1 = 102 AND height > 170);

-- 101학과 다니는 학생
-- 101학과 재직중인 교수
SELECT studno, name, deptno1
from student
where deptno1 = 101
union all
select profno, name, deptno
from professor
where deptno = 101;
-- 컬럼해더명이 먼저 온 것으로 합쳐짐

SELECT studno 식별번호, name 이름, deptno1 학과
from student
where deptno1 = 101
union all
select profno, name, deptno
from professor
where deptno = 101
order by 2; -- 숫자는 컬럼의 순서를 의미한다.
-- order by 이름; -- 별칭 지정시 별칭으로 정렬해야함. 미지정시 먼저 온 컬럼명으로 지정
-- order by 식별번호;

SELECT studno 식별번호, name 이름, deptno1 학과, tel
from student
where deptno1 = 101
union all
select profno, name, deptno, null
-- select profno, name, deptno, '연락처 비공개' -- 리터럴로 채워넣음
-- select profno, name, deptno, email -- 서로 문자열이라 가능. 직관성이 떨어질 수 있으므로 연락처같은 별칭지정
from professor
where deptno = 101;

-- 교집합
-- 주전공 101, 부전공이 201
select *
from student
where deptno1 = 101 AND deptno2 = 201;

select *
from student
where deptno1 = 101
intersect
select *
from student
where deptno2 = 201;

-- 차집합
select *
from student
where deptno1 = 101
except
select *
from student
where deptno2 = 201;
