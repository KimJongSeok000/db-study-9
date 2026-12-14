-----------------------------
DLL 제약조건 key

PK(Primary Key) 기본키 (테이블당 한개만 설정 가능)
FK(Foreign Key) 외래키 (다른 테이블 식별 참조)

create table t4
(
	no numeric(3) PRIMARY KEY, -- 기본키 설정(NOT NULL, UNIQUE 포함)
	name varchar(8),
	birth date
);

select * from t4;

insert into t4 values (1, 'name1', current_date);
insert into t4 values (1, 'name2', current_date); -- PK 중복 불가
insert into t4 values (null, 'name2', current_date); -- PK null 불가

------------------ 기본키 한개만 설정
create table t5
(
	no numeric(3) PRIMARY KEY, -- 기본키 설정(NOT NULL, UNIQUE 포함)
	id varchar(32) PRIMARY KEY, -- PK 두개 설정하는 표기, 불가능
	name varchar(8),
	birth date
);

create table t5
(
	no numeric(3), -- 기본키 설정(NOT NULL, UNIQUE 포함)
	id varchar(32), -- PK 두개 설정하는 표기, 불가능
	name varchar(8),
	birth date,
	constraint t5_PK PRIMARY KEY (no, id) -- no id 두개 컬럼을 묶어서 PK로 설정
);

insert into t5
values (1, '1', 'name1', current_date);

insert into t5
values (1, '2', 'name1', current_date);

insert into t5
values (2, '1', 'name1', current_date);

insert into t5
values (2, '2', 'name1', current_date);

select * from t5;





