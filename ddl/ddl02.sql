---------------------------
DDL 테이블 제약 조건

- DEFAULT : 저장되는 값이 없을때 저장할 기본값

CREATE TABLE new_table3 -- 테이블 설계 정의 	테이블 스키마
(
	no numeric(3) DEFAULT 0, -- 3자리 숫자
	name varchar(8) DEFAULT 'NONAME', -- 8자리 문자
	birth date DEFAULT CURRENT_DATE -- 날짜
);

insert into new_table3
VALUES (1, 'name1', '2020-02-01');

select * from new_table3;

insert into new_table3
VALUES (1, null, '2020-02-02'); -- null이란 값을 지정했기에 디폴트값이 아님

insert into new_table3 (no, birth)
VALUES (3, '2020-02-03'); -- 지정하지 않은 name 칼럼은 기본값(default) 적용

insert into new_table3 (no, name)
VALUES (4, 'name4');

insert into new_table3 (name, birth)
VALUES ('name5', '2020-02-05');

insert into new_table3
VALUES (DEFAULT, DEFAULT, DEFAULT);

insert into new_table3
VALUES (6, 'name6', DEFAULT);

------------------------------------

UNIQUE : 중복되지 않는 유일한 값
NOT NULL : null 값은 저장불가 (꼭 값이 있어야한다)

무결성 (DB 기본내용 -> 키값이 중복X + not null)
	> 정확성 : 실제값이 정확하게 올바르게 저장
			키 저장 : 172.4	-> 1724 X
			생일 : 1995-10-3 -> 1995-20-30 X
	> 일관성 : 같은 의미를 가진 데이터는 일관된 값을 보존(보유) - 데이터가 동일
		식당 테이블 키오스크 : 15,000원
		식당 포스기(인포카운터) : 13,000원 X
	> 완전성 : 필요 데이터가 존재
		회원가입 -> 전화번호 인증 필수 -> 전화번호:null ? X
		배달주문 -> 메뉴, 주문자 필요 -> 메뉴만 있고 주문자가 없다 ? X
	> 신뢰성 : 데이터에 대한 믿음(신뢰)
		계좌 잔액 10만원 -> 조회할 때 마다 10만원 -> 8만원? 9만원? X
		신발 구매 -> 재고확인 1개 -> 창고 -> 가지러갔더니 0개 X

CHECK : 저장 가능한 범위 설정

---------------------------------------------

CREATE TABLE t1
(
	no numeric(3) UNIQUE,
	name varchar(8) NOT NULL,
	birth DATE
);

insert into t1
values (1, 'name1', current_date);

insert into t1
values (2, null, current_date); -- not null 제약인 name 컬럼에 null 저장 시도 -> 실패

insert into t1
values (2, 'name2', current_date);

insert into t1
values (2, 'name3', current_date); -- UNIQUE 제약인 no 컬럼칸에 중복된 값 저장 시도 ->실패

insert into t1
values (3, 'name3', current_date);

insert into t1 (no, birth) -- name 칼럼 생략
values (4, current_date); -- default가 있으면 default 저장, 생략한 name에 null이 저장될 예정 -> not null 제약 위배

insert into t1 (name, birth) -- no 컬럼 생략, no UNIQUE 제약 보유
values ('name4', current_date); -- null 저장가능, 중복된 값 저장 불가

select * from t1;

----------------------------------------------

create table t2
(
	no numeric(3) CONSTRAINT T2_NO_UNIQUE UNIQUE,
	name varchar(8) constraint t2_name_notnull not null,
	birth date,
	score numeric(3) constraint t2_score_check check (score between 0 and 100),
	pass varchar(2) constraint t2_pass_check check (pass in ('Y', 'N')) -- Y|N T|F True|False 1|0
	-- pass bloolean
);

데이터 타입
숫자 / 문자 / 날짜
numeric, integer / varchar, text / date, timestamp

numeric(자리수)
numeric(3) : 3자리수
numeric(6) : 6자리수

numeric(전체 자리수, 소수점 자리수)
numeric(6, 3) : 전체 6자리, 소수점 3자리
				123.456 O
				10.511 O
				1234.56 X (6,2) (7,3)
numeric : 자리수 표기 없으면 제한없이 숫자

varchar(글자수)
varchar(6) : 6글자, 한글 6글자 포함 (postgresql 은 글자수로 인식)
			바이트 : 숫장여문 1바이트, 한글 3바이트
			varchar(12) -> 12자리? 12byte? 인식 기준 확인
						-> 만약 12byte로 인식시 한글 저장(한글자 3byte)하면 4글자까지 제한 (oracle DB는 byte로 인식)

date/ timestamp

boolean True/False

-------------------------------------------------------------

insert into t2
values (1, 'name1', current_date, 60, 'Y');

insert into t2
values (1, 'name1', current_date, 60, 'Y'); -- no unique 위배

insert into t2
values (2, null, current_date, 60, 'Y'); -- name not null 위배

insert into t2
values (2, 'name2', current_date, 160, 'Y'); -- score(0~100) 위배

insert into t2
values (2, 'name2', current_date, 70, 'T'); -- pass('Y', 'N') 위배

insert into t2
values (2, 'name2', current_date, 70, 'Y');

insert into t2
values (3, 'name3', current_date, 66, 'N');

select * from t2;

----- boolean 컬럼

create table t3
(
	no integer,
	pass boolean default false
);

insert into t3 values(1, true);
insert into t3 values(2, false);
insert into t3 values(3);

select * from t3 where pass = false;
select * from t3 where pass;
select * from t3 where not pass;
select * from t3;

select *
from information_schema.table_constraints
where table_name = 't2';
