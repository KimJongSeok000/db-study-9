-- DB함수

-- 단일행 함수, 복수행 함수

-- 행 하나에 적용해서 행마다 결과가 나오는 함수 : 단일행 함수(문자 ,숫자, 날짜, 형변환...)

select initcap('abc');

select ename, initcap(ename) from emp;

select name, LOWER(name), UPPER(name) from student;

select name, length(name) from student;

select length('abcd'), OCTET_LENGTH('abcd'), -- 사이즈 몇 바이트 (오라클 DB기준:LENGTHB)
	   length('한글'), OCTET_LENGth('한글'); -- 한글은 한글자에 3바이트

-- emp 직원 이름이 5글자 이상인 직원들은?
select *
from emp
where length(ename) >= 5;

select '아침' || '점심',
	concat('아침', '점심');

-- SUBSTR(대상값|컬럼, 시작지점(1~), 자릿수)
select SUBSTR('abcdefg', 1, 3);
SELECT SUBSTR(name, 3, 5) from student;

select
	left('abcdefg', 3),
	right('abcdefg', 3);
	-- 뒤에서 4번째부터 2글자 -4 ,2는 불가. 마이너스 인덱스 불가
select
	right('abcdefg', 4),
	left(right('abcdefg', 4), 4),
	SUBSTR(RIGHT('abcdefg', 4), 1, 2);

-- 특정 대상의 시작위치
select
	'2026-02-14 10:11:36',
	STRPOS('2026-02-14 10:11:36', '-'),
	POSITION(':' IN '2026-02-14 10:11:36'),
	STRPOS('2026-02-14 10:11:36', '-'),
	SUBSTR('2026-02-14 10:11:36', 5+1),
	SUBSTR('2026-02-14 10:11:36', (STRPOS('2026-02-14 10:11:36', '-'))+1),
	strpos(Substr('2026-02-14 10:11:36', (STRPOS('2026-02-14 10:11:36', '-'))+1), '-' ),
	STRPOS('2026-02-14 10:11:36', '-') + STRPOS(SUBSTR('2026-02-14 10:11:36', (STRPOS('2026-02-14 10:11:36', '-'))+1), '-');
	-- 5													3													
	--두번째 - 표시 위치값

-- split_part(대상값, 구분자, 몇번째)
select
	'2026-02-14',
	split_part('2026-02-14', '-', 1),
	split_part('2026-02-14', '-', 2),
	split_part('2026-02-14', '-', 3);

select
	tel,
	split_part(tel, ')', 1),
	STRPOS(tel, ')'),
	SUBSTR(tel, 1, 3),
	SUBSTR(tel, 1, STRPOS(tel, ')')-1)
from student;
-- 055)381-2158
-- 지역번호 추출

-- LPAD RPAD 왼쪽 오른쪽 채우기
select
	LPAD('문자', 10, '-'),
	RPAD('abcd', 8, '*'),
	LPAD(5::text, 2, '0'),
	LPAD(5::text, 3, '0'),
	LPAD(19::text, 2, '0');  -- 숫자::text  -  문자형태로 변환

-- 공백/특정문자 양쪽 제거
TRIM()

select '*' || TRIM(' abcd ') || '*',
	'*' || LTRIM(' abcd ') || '*',
	'*' || RTRIM(' abcd ') || '*',
	'*' || ' abcd ' || '*',
	LTRIM('**abcd**', '*'),
	RTRIM('//abcd//', '/');

-- REPLACE(대상, 찾는값, 바꿀값)
select
	replace('abcde', 'c', '!');

select
	birthday,
	replace(birthday::text, '-', '/') -- text로 변환해줘야함
from student;

/*---------------*/
숫자관련

select
	round(1.123),
	round(1.789),
	round(1.789, 1), -- 소수점 1번째 자리수까지 반올림
	round(1.7891234, 3),
	round(1.7891234, 0),
	round(3421.7891234, -1), -- 마이너스 가능
	round(3421.7891234, -2),
	TRUNC(1.7891234, 2), -- 버림
	TRUNC(1.7891234),
	MOD(15, 4), -- 나머지 연산자
	15%4,
	CEIL(123.123), -- 가장 인접한 큰 정수
	FLOOR(123.123), -- 인접한 작은 정수
	POWER(2, 5), -- 제곱함수. 2의 5제곱
	POWER(3, 4) -- 3의 4제곱
	;

-- 주의상항 나누기
select
	7/2, -- 정수/정수 ->결과도 정수, 소수점 자리수 손실(버림)
	7/2.0, -- 실수형제시
	7::numeric/2; -- numeric 자료형 변환

select
	ROW_NUMBER() OVER() 행번호,
	CEIL(ROW_NUMBER() OVER() / 3.0) 그룹번호,
	CEIL(ROW_NUMBER() OVER() / 4.0) 팀번호,
	empno,
	ename
from emp;
/*
	1 / 3.0 = 0.3333 -> 1
	2 / 3.0 = 0.6666 -> 1
	3 / 3.0 = 1.0 ->1

	4 / 3.0 = 1.333 -> 2
	5 / 3.0 = 1.666 -> 2
	6 / 3.0 = 2.0 ->2

	...
*/

-------------------
날짜

select
	current_date, -- 전체 날짜
	NOW(), -- 현재 날짜 + 시간
	current_timestamp;

select  -- 날짜의 간격/기간
	AGE('2026-05-15', '2026-12-05'),
	AGE('2026-12-05', '2026-05-15'),
	'2026-12-05'::date - '2026-05-15'::date; -- date 날짜로 타입 변환 후 날짜 - 날짜연산
	-- 일수 단위의 차이

-- 월단위
select
	extract(month from AGE('2026-12-05', '2026-05-15')),
	extract(month from AGE('2026-12-05', '2024-05-15')), -- 월만 따져서 위와 같이 6이 나옴
	extract(year from AGE('2026-12-05', '2024-05-15')),
	extract(day from AGE('2026-12-05', '2024-05-15')),
	extract(year from AGE('2026-12-05', '2024-05-15')) * 12 + extract(month from AGE('2026-12-05', '2024-05-15')), -- 월단위 차이
	AGE(current_date, '2024-05-15')
	;

select
	current_date + INTERVAL '3 months',
	current_date + INTERVAL '6 months',
	current_date + INTERVAL '9 months',
	current_date - INTERVAL '4 months',
	current_date + INTERVAL '3 years',
	current_date + INTERVAL '3 days',
	(current_date + INTERVAL '3 months')::date -- 시간 제외하고 날짜만 남기기
	;

select
	NOW(),
	current_timestamp,
	DATE_TRUNC('day', now()),
	DATE_TRUNC('month', now()),
	DATE_TRUNC('year', now()),
	current_date + 7, -- date 타입 + 연산 ->일단위 계산
	current_date + INTERVAL '7 days',
	DATE_TRUNC('month', current_date + INTERVAL '1 month'), -- 다음달의 첫날
	((DATE_TRUNC('month', current_date)) - INTERVAL '1 day')::date, -- 저번달의 마지막날
	DATE_TRUNC('month', current_date)::date - 1
	;

select
	hiredate,
	extract(year from hiredate),
	extract(month from hiredate),
	extract(day from hiredate),
	AGE(current_date, hiredate) -- 오늘 기준 근속일
from emp;

