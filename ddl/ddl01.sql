/********************************************/

-- 테이블 : 생성, 수정, 삭제
-- 데이터 : 생성, 수정, 삭제, (조회)

DDL : 테이블 조작

테이블 생성

CREATE TABLE 테이블명
(
	컬럼명 컬럼타입 기타속성/제약,
	컬럼명 컬럼타입 기타속성/제약,
	컬럼명 컬럼타입 기타속성/제약,
	컬럼명 컬럼타입 기타속성/제약,
	컬럼명 컬럼타입 기타속성/제약...
);

PostgreSQL 주요 데이터 타입(컬럼타입)
	정수 : smallint, integer(int), bigint
	실수 : numeric(전체자리, 소수자리), real, double precision
	문자 : char(n) 고정길이, varchar(n) 가변길이, text 길이제한없이 문자열
	날짜 : date 날짜, time 시간, timestamp 날짜+시간
	논리 : boolean (true|false)
	기타 : json, jsonb, uuid ...등 (vector)

	* varchar(8) : 문자 글자수 8자리 저장

CREATE TABLE new_table -- 테이블 설계 정의 	테이블 스키마
(
	no numeric(3), -- 3자리 숫자
	name varchar(8), -- 8자리 문자
	birth date -- 날짜
);

select * from new_table;

create table new_table2
(
	no integer,
	name varchar(16),
	birth date,
	created_at timestamp DEFAULT now(), -- 생성일시. 기본값 현재시간
	is_active boolean DEFAULT true -- 논리형 기본값 창
);

select * from new_table2;

-- 테이블 목록 확인
select table_name
from information_schema.tables
where table_schema = 'public';

select table_name
from information_schema.tables
where table_schema = 'public'
and table_name LIKE '%emp%';

-----------------------------------------
테이블 복사
create table AS ...

select * from dept2;

> dept2 테이블 복사하여 dept3 테이블 생성
> 테이블 구조 + 데이터 복사

create table dept3
AS
select * from dept2;
select * from dept3;

> 테이블 구조 일부 + 데이터 복사 dept4

create table dept4
AS
select dcode, dname from dept2;
select * from dept4;
-- where dcode in (1001, 1002, 1003)  -  해당 데이터만 복시

> 테이블 구조만(데이터 제외) 복사 dept5

create table dept5
AS
select * from dept2
where 1=2; -- 데이터 조회 안되게 거짓 조건
select * from dept5;

> 구조만 복사 PostgreSQL 전용 문법
create table dept6 (LIKE dept2 INCLUDING ALL);
-- 기본값, NOT NULL, PK 제약조건도 다 복사
select * from dept6;

-----------------------------------------------------
테이블 변경(수정)

select * from dept4;

> loc 컬럼 추가

ALTER TABLE dept4
ADD COLUMN loc varchar(32);

> lv 컬럽 추가 기본값

ALTER TABLE dept4
ADD COLUMN lv integer DEFAULT 1;

> 컬럼 이름 변경 loc -> area

ALTER TABLE dept4
RENAME COLUMN loc TO area;

select * from dept4;

> 컬럼 타입 변경

ALTER TABLE dept4
ALTER COLUMN area TYPE varchar(50);

> 컬럼 기본값 변경 (제약/속성)

ALTER TABLE dept4
ALTER COLUMN lv SET DEFAULT 2; -- 현재 값이 아니라 기본값 수정

> 컬럼 삭제

ALTER TABLE dept4
DROP COLUMN lv;

> 테이블 이름 변경

ALTER TABLE dept4
RENAME TO dept4_new;
select * from dept4;
select * from dept4_new;

> 테이블 포멧(초기화)
TRUNCATE TABLE 테이블명;
select * from dept4_new;
TRUNCATE TABLE dept4_new;

> 테이블 삭제
DROP TABLE 테이블명;
DROP TABLE dept4_new;
select * from dept4_new;

DROP TABLE IF EXISTS dept5;
select * from dept5;
select * from dept6;



