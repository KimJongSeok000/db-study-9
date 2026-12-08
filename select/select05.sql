타입 변환

TO_CHAR -- 문자로	to_char(값, '형식')
TO_DATE -- 날자로	to_date(값, '형식')
TO_NUMBER -- 숫자로	to_number(값, '형식')
::타입 -- postgresql의 형 변환 연산자 ::int ::text ::date ::numeric
CAST(값 AS 타입) -- SQL 형변환

select 2 + 3 ;
select 2 + '4'; -- 자동 형변환(암묵적/묵시적) : 문자형'4'를 숫자로 바꿔서 계산
select 2 || '4'; -- 24
select 2 + '4'::int; -- 명시적 형변환
select 2 + cast('4' as int); -- 명시적 형변환

select * from emp;
select sal + 500 from emp;

select * from student;
select jumin::numeric + 500 from student;

select
	12345,
	12345::text,
	current_date,
	to_char(current_date, 'yyyy'),
	to_char(current_date, 'yy'),
	to_char(current_date, 'mm'),
	to_char(current_date, 'dd'),
	to_char(current_date, 'yyyymmdd'),
	to_char(current_date, 'yymmdd'),
	to_char(current_date, 'yyyy-mm-dd'),
	to_char(current_date, 'yyyy/mm/dd'),
	to_char(current_date, 'yyyy년 mm월 dd일'),
	to_char(current_date, 'day'), -- 요일
	to_char(current_date, 'q'); -- 분기

select
	to_char(birthday, 'yy'),
	to_char(birthday, 'mm'),
	to_char(birthday, 'dd')
from student;

select
	to_char(current_date, 'yyyy-mm-dd hh24:mi:ss'),
	to_char(current_timestamp, 'yyyy-mm-dd hh24:mi:ss'),
	to_char(now(), 'yyyy-mm-dd hh24:mi:ss'),
	to_char(now(), 'yyyy-mm-dd hh:mi:ss'),
	to_char(now(), 'yyyy-mm-dd am hh:mi:ss');

select
	'12345'::int,
	TO_NUMBER('12345', '99999'),
	TO_NUMBER('12345', '999'), -- 3자리까지만 나옴, 데이터 손실 발생
	'123456789'::int,
	'123456789123456789'::numeric, -- 정수 및 소수까지 가능
	-- '123456789123456789'::int -- 정수형 숫자. 자료형 범위 초과
	5/2, -- 2  - 데이터 손실 발생
	5/2.0, -- 2.500...
	5/2::numeric, -- 2.500...
	to_number('12a345', '99999'), -- a가 생략됨, 5가 짤림
	to_number('12,345', '99999'), -- ,가 생략되면서 5가 짤림
	to_number('12,345', '99,999');

select
	to_char(12345, '99999'),
	to_char(12345, '09999999'), -- 빈 공간을 0으로 채움
	to_char(12345, '99999.99'),
	to_char(12345, '999,999,99'),
	to_char(123456789, 'fm9,999,999,999'); -- FM : 앞쪽 공백 제거

-- TO_DATE
select
	-- '2025-11-23' + 3 -- text + int 불가능
	'2025-11-23' || 3,
	'2025-11-23'::date + 3, -- 일단위 계산
	'2025-11-23'::date + 5,
	'2025/11/23'::date + 5,
	'20251123'::date + 8,
	TO_DATE('2025-03-04', 'yyyy-mm-dd'),
	TO_DATE('25/03/04', 'yy/mm/dd'),
	TO_DATE('2025,03,04', 'yyyy,mm,dd');

select
	'2026-03-23',
	substr('2026-03-23', 6, 2),
	TO_DATE('2026-03-23', 'yyyy-mm-dd'),
	'2026-03-23'::date,
	TO_CHAR('2026-03-23'::date, 'mm') -- 월을 추출
;

-- 이번달의 마지막 날을 조회
-- 다음달 1일에서 -1일을 한다
select
	current_date,
	current_date + INTERVAL '1 month',
	date_trunc('month', (current_date + INTERVAL '1 month')),
	(date_trunc('month', (current_date + INTERVAL '1 month')))::date - 1 "이번달 마지막 날"	
;
	
