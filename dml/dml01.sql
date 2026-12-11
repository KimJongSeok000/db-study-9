-------------------------------------
DML 테이블 내부에 있는 데이터 조작

데이터(행단위) -> 컬럼값

저장		INSERT
수정		UPDATE
삭제		DELETE
생성		MERGE

INSERT INTO 테이블명 (컬럼명, 컬럼명, ...)
VALUES (데이터값, 데이터값, ...)

전체 컬럼에 데이터 저장 + 컬럼 순서에 맞춰서 저장 -> 컬럼명 생략 가능
컬럼 개수가 맞지 않으면 컬럼 순서대로 앞에서부터 저장하고 나머지는 기본값
INSERT INTO 테이블명
VALUES (데이터값, 데이터값, ...)

select * from new_table1;

INSERT INTO new_table1 (no, name, birth)
VALUES (1, 'name1', current_date);

INSERT INTO new_table1 (no, name, birth)
VALUES ('name2', 2, current_date); -- 컬럼/값 순서가 다름. 컬럼 타입이 다름 -> 저장불가

INSERT INTO new_table1 (name, no, birth)
VALUES ('name2', 2, current_date); -- 컬럼/값 순서 맞춰주면 저장 가능

INSERT INTO new_table1 (name, no, birth)
VALUES ('name3', 3, '2020-02-25'); -- TO_DATE() | ::date 날짜타입 자동변환 됨

select * from new_table1;

INSERT INTO new_table1		-- no, name, birth 순서
VALUES (4, 'name4', current_date);

INSERT INTO new_table1		-- no, name, birth 순서
VALUES (5, 'name5');	-- null로 들어감. 수행자체가 안되는 DB도 있음

INSERT INTO new_table1		-- no, name, birth 순서
VALUES (6, 'name6', null);

-- 여러 데이터를 한번에 저장
INSERT INTO new_table1
values 
	(7, 'name7', null),
	(8, 'name8', current_date),
	(9, 'name9', '2021-12-31');

---------------------------------------------
데이터 복사

다른 테이블에 있는 데이터를 조회하여 데이터 복사

select * from new_table1;
select * from new_table2;

insert into new_table2 (no, name, birth) -- 5개 컬럼 존재. 3개 컬럼 복사, 나머지 2개는 기본값(DEFAULT)
select no, name, birth from new_table1;

insert into new_table2 (no, name, birth)
select no, name, birth from new_table1
where no < 5;

insert into new_table2 (no, name, birth)
select 10, 'name10', current_date;

--------------------------------
데이터 수정 UPDATE

UPDATE 테이블명
SET 
	컬럼명 = 값,
	컬럼명 = 값,
	컬럼명 = 값 ...
where 조건;

-- dept2 복사 -> dept3
select * from dept3;

Seoul Branch Office -> Incheon Branch Office

UPDATE dept3
SET area = 'Incheon Branch Office'
-- select * from dept3
where area = 'Seoul Branch Office';

Sales1 Team -> Sales First Team

UPDATE dept3
SET dname = 'Sales First Team'
-- select * from dept3
where dcode = '1008';
-- where dname = 'Sales1 Team';

-- delete update 처리시 타겟을 명확하게 지정하고 진행해야하는데 식별자|기본키|PK 역할 컬럼을 기준으로 처리한다
-- 조건을 누락하면 전체 데이터가 다 적용되므로 주의. select 조회로 조건이 맞는지 확인하면 좋다.

-- 테이블 복사
create table professor2
AS
select * from professor;
select * from professor2;

> bonus를 받는 교수들의 보너스 금액을 +100 (100원 인상)

UPDATE professor2
-- SET bonus = 200
SET bonus = bonus + 100
-- select * from professor2
where bonus is not null;
select * from professor2;

교수 번호 1001 인 사람 bonus 10만원 더 인상
UPDATE professor2
SET bonus = bonus + 10
-- select * from professor2
where profno = 1001;

------------------------------
TCL
Transaction  -- 처리단위

BEGIN		트랜잭션 시작
COMMIT		확정
ROLLBACK	취소(되돌리기)

pgAdmin 툴로 접근, sql 쿼리 실행. 기본값 Auto COMMIT;

begin -> commit
begin -> rollback

1) rollback

select * from new_table2;

begin;
insert into new_table2 (no, name, birth) values (11, 'name11', current_date);
-- insert
-- insert
-- update
select * from new_table2;
rollback;

2) commit

begin;
insert into new_table2 (no, name, birth) values (12, 'name12', current_date);
commit;
select * from new_table2;

3) DDL 테이블 생성/수정/삭제

begin;
drop table new_table2;  -- drop table rollback은 Postgresql에서 제공하는 기능. 다른 플랫폼에선 불가능함
rollback;
select * from new_table2;

/********************************************/
데이터 삭제
DELETE

DELETE FROM 테이블명
WHERE 조건; -- 조건을 빼먹으면 모든 데이터가 날라감

select * from dept3;
select *
-- DELETE
from dept3
where dcode = '0001'; -- delete를 주석처리하고 확인 후 delete부터 이후 영역 잡고 실행

begin;
select *
-- DELETE
from dept3
where dcode = '1003';
rollback;

begin;
select *
-- DELETE
from dept3
where dcode = '1003';
rollback;

-- 삭제
truncate vs delete
delete	 : DML where 조건 적용 후 삭제 가능.	 특정 행만 삭제	상대적으로 느림
truncate : DLL 전체 포맷 삭제.				 전체 초기화		빠름
* 트랜젝션 적용시 rollback 가능 (오라클 DB의 경우 truncate 적용시 바로 commit되어 rollback 불가능)
