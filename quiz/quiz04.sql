--1.
--Student 테이블에서 모든 학생들의 이름과 태어난 생일 년도, 생일 월, 생일 일 을 구분해서 출력하세요.
select * from student;
select
	name 이름,
	extract(year from birthday) 년도,
	extract(month from birthday) 월,
	extract(day from birthday) 일
from student;

select
	name 이름,
	jumin,
	substr(jumin, 1, 2) 년도, -- 4자리 -> 뒤에 2자리
	substr(jumin, 3, 2) 월,
	substr(jumin, 5, 2) 일, -- LPAD '0'
	split_part(birthday::text, '-', 1),
	split_part(birthday::text, '-', 2),
	split_part(birthday::text, '-', 3)
from student;

--2.
--Student 테이블의 tel 컬럼을 사용하여 1 전공번호(deptno1)가 201번인
--학생의 이름과 전화번호, ‘)‘ 가 나오는 위치를 출력하세요.
select
	name,
	tel,
	POSITION(')' IN tel) 괄호위치,
	strpos(tel, ')') 괄호위치
from student
where deptno1 = 201;


--3.
--Student 테이블에서 1 전공이 101번인 학생들의 tel 컬럼을 조회하여
-- 3 이 첫 번째로 나오는 위치를 이름과 전화번호와 함께 출력하세요.
select
	name,
	tel,
	position('3' in tel) 첫3위치,
	strpos(tel, '3') 첫3위치 
from student
where deptno1 = 101;


--4.
--Student 테이블을 참조해서 아래 화면과 같이 1 전공이(deptno1 컬럼) 201번인 학생의 이름과 전화번호와 지역번호를 출력하세요.
--단 지역번호는 숫자만 나와야 합니다.
select
	name,
	tel,
	split_part(tel, ')', 1) 지역번호,
	SUBSTR(tel, 1, STRPOS(tel, ')')-1) 지역번호
from student
where deptno1 = 201;