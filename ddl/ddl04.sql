--------------------------
FK(외래키)

student (profno 컬럼) --> profssor (profno)

외래키 FK : 다른 테이블에 있는 키값 참조하는 컬럼
- 참조하는 테이블(부모테이블)에 존재하는 값만 사용 가능 (null도 가능)
- 외래키 대상으로 설정된 부모테이블 입장에서 자신을 참조하는 자식테이블 데이터가 존재하면 설정에 따라 삭제 불가(삭제 가능은  함)

외래키 삭제 조건
ON DELETE CASCADE -> 해당값 참조하는 자식 데이터도 같이 삭제
ON DELETE SET NULL -> 부모값 삭제시 자식 데이터를 NULL로 변경
ON DELETE SET DEFAULT -> 부모값 삭제시 자식 데이터를 DEFAULT 값으로 변경

ON DELETE NO ACTION -> 참조하는 자식값이 있으면 부모 데이터 삭제 불가 (기본값)

-- 맴버, 취미클럽

create table t_club
(
	id numeric(3) primary key,
	name varchar(16)
);

drop table t_member;

create table t_member
(
	id numeric(3) primary key,
	name varchar(16),
	-- 외래키 FK 설정
	-- club_id numeric(3) REFERENCES t_club(id) -- 기본설정
	-- club_id numeric(3) REFERENCES t_club(id) on delete cascade
	club_id numeric(3) REFERENCES t_club(id) on delete set null
	club_id numeric(3) CONSTRAINT T_MEMBER_CLUB_ID_FK REFERENCES t_club(id) on delete set null
);

select * from t_club;
select * from t_member;

insert into t_club values (1, '독서');
insert into t_club values (2, '낮잠');
insert into t_club values (3, '등산');
insert into t_club values (4, '낚시');

insert into t_member values
	(1, 'name1', 2),
	(2, 'name2', 1),
	(3, 'name3', 4);
	
select *
from t_member m, t_club c
where m.club_id = c.id;

insert into t_member values (3, 'name4', 4); -- PK중복
insert into t_member values (null, 'name4', 4); -- PK NOT NULL
insert into t_member values (4, 'name4', 5); -- 참조하는 부모 테이블에 없는 값(1~4만 존재하는 상태, 5는 없음
insert into t_member values (4, 'name4', null); -- null 은 가능
insert into t_member values (5, 'name5', 3);

select *
from t_member m left outer join t_club c
on m.club_id = c.id;

-- 부모테이블 데이터 삭제 시도

select *
-- delete
from t_club
where id = 3; -- 자식 테이블에서 참조중이기 때문에 삭제 불가

-- 자식 테이블 데이터를 먼저 삭제해야 부모 테이블 데이터 삭제 가능
select *
-- delete
from t_member
where club_id = 3;

select *
-- delete
from t_member
where club_id = 4;

-----------------------------------------------

테이블 생성 후 추후에 외래키 추가 / 삭제
ALTER TABLE t_member DROP CONSTRAINT t_member_club_id_fkey; -- 테이블_컬럼_fkey

ALTER TABLE t_memeber
AND CONSTRAINT fk_member_club FOREIGN KEY (club_id) REFERENCES T_CLUB(id) ON DELETE SET NULL;

select *
from information_schema.table_constraints
where table_name = 't_member';

