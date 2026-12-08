--1.
-- emp 테이블에서 20 번 부서에 소속된 직원들의 이름과 3-4 번째
-- 글자만 '-' 으로 변경해서 출력하세요 .
select * from emp;
select
	ename, replace(ename, substr(ename, 3, 2), '--'),
	-- SUBSTR(ename, 1, 2) || '--' || substr(ename, 5)
from emp
where deptno = 20;
-- replace는 중복도 바뀌므로 주의
-- 덮어쓰기 overlay(대상 placing 바꿀문자 from 시작위치 for 길이)

--2.
-- Student 테이블에서 1전공(deptno1)이 101 번인 학생들의 이름과
-- 주민등록번호를 출력하되 주민등록번호의 뒤 7자리는 ‘-’ 과 '/' 로 표시되게 출력하세요.
select * from student;
select
	name, replace(jumin, substr(jumin, 7, 7), '-/-/-/-') 주민뒷자리숨김,
	overlay(jumin placing '-/-/-/-' FROM 7 FOR 7),
	substr(jumin, 1, 6) || '-/-/-/-',
from student
where deptno1 = 101;

--3,
-- Student 테이블에서 아래 그림과 같이 1 전공이 102 번인 학생들의 이름과 전화번호, 전화번호에서 국번 부분만 ‘*’ 처리하여 출력하세요.
-- 단 모든 국번은 3자리로 간주합니다.
select
	name, tel, replace(tel, substr(tel, 5, 3), '***'),
	substr(tel, 1, 4) || '***' || substr(tel, 8)
from student
where deptno1 = 102;

-- ++Option
-- 응용) 가운데 자리 숫자의 자리수에 맞춰서 *로 바꾸기
--   3자리 -> ***
--   4자리 -> ****
SELECT 
    name, tel,
    replace(tel, SUBSTR(tel, STRPOS(tel, ')') + 1, STRPOS(tel, '-') - STRPOS(tel, ')') - 1),
        	LPAD('', STRPOS(tel, '-') - STRPOS(tel, ')') - 1, '*')),
	split_part(split_part(tel, ')', 2) , '-', 1), -- 가운데 자리수 추출
	strpos(tel, ')'), strpos(tel, '-'),
	strpos(tel, '-') - strpos(tel, ')'), -- 가운데 자리수 추출
	substr(tel, 1, strpos(tel, ')') ) || repeat('*', strpos(tel, '-') - strpos(tel, ')')) || '-' || split_part(tel, '-', 2)
FROM student
WHERE deptno1 = 102;
-- repeat('*', 10) : '*'을 10번 반복

--4.
-- Student 테이블에서 아래와 같이 deptno1 이
-- 101 번인 학과 학생들의 이름과 전화번호와 전화번호에서
-- 지역번호와 국번을 제외한 나머지 번호(끝 4자리 번호)를 * 로 표시해서 출력하세요.
select
	name, tel,
	replace(tel, split_part(tel, '-', 2), rpad('', length(split_part(tel, '-', 2)), '*')),
	replace(tel, right(tel, 4), '***'),
	split_part(tel, '-', 1) || '-****',
	substr(tel, 1, strpos(tel, '-')) || '-****'
from student
where deptno1 = 101;