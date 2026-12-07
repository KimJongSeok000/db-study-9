/*---------------------------------------------
CHAPTER 03 관계형 데이터 모델
---------------------------------------------*/

1. 관계형 데이터 모델

- 1970년 E. F. Codd 제안. 데이터를 2차원 표(테이블) 형태로 표현
- 구성 요소 : 구조(릴레이션) + 연산(관계 대수, SQL) + 제약 조건(키, 무결성)


/*---------------------------------------------*/
2. 릴레이션 용어

이론 용어 실무/SQL 용어 파일 시스템 용어
릴레이션(relation) 테이블(table) 파일(file)
튜플(tuple) 행(row), 레코드 레코드(record)
속성(attribute) 열(column), 컬럼 필드(field)
도메인(domain) 데이터 타입 + 허용 범위 -

차수(degree) 속성(열)의 개수 학생 테이블 : 8
카디널리티(cardinality) 튜플(행)의 개수 학생 테이블 : 7

릴레이션 스키마 = 릴레이션 이름 + 속성 이름들 학생(학번, 이름, 주소, 학년, ...) → 잘 바뀌지 않음 (정적)
릴레이션 인스턴스 = 어느 순간에 들어 있는 튜플들 → 입력/수정/삭제로 계속 바뀜 (동적)


/*---------------------------------------------*/
3. 릴레이션의 특성

- 튜플의 유일성 : 똑같은 행이 두 개 있으면 안 됨 → 그래서 키가 필요
- 튜플의 무순서 : 행에는 순서가 없음 → 순서가 필요하면 ORDER BY
- 속성의 무순서 : 열의 순서도 의미 없음 (이름으로 구분)
- 속성의 원자성 : 한 칸에는 값 하나만 (취미 = '독서, 등산' 처럼 여러 값 X) → 8장 제1정규형


/*---------------------------------------------*/
4. 키 (key)

슈퍼키(super key) 튜플을 유일하게 구분할 수 있는 속성(들)의 집합 (학번), (학번, 이름), (휴대폰번호, 주소) ...
후보키(candidate key) 슈퍼키 중에서 꼭 필요한 속성만 남긴 것(최소성) (학번), (휴대폰번호)
기본키(primary key) 후보키 중에서 대표로 고른 하나 (학번) → NULL X, 중복 X
대체키(alternate key) 기본키로 뽑히지 않은 나머지 후보키 (휴대폰번호) → UNIQUE 로 지정
외래키(foreign key) 다른 테이블의 기본키를 참조하는 속성 수강.학번 → 학생.학번

슈퍼키 ⊇ 후보키 ⊇ 기본키

기본키 고르는 기준
- NULL 이 없어야 함, 값이 잘 바뀌지 않아야 함, 짧고 단순한 것
- 이름(동명이인), 주소(바뀜)는 X


/*---------------------------------------------*/
5. 무결성 제약 조건 (integrity constraint)

데이터가 정확하고 일관되게 유지되도록 DBMS 가 지키게 하는 규칙

도메인 무결성 값이 정해진 타입/범위 안에 있어야 함 데이터 타입, CHECK, NOT NULL, DEFAULT
개체 무결성 기본키는 NULL, 중복이 될 수 없음 PRIMARY KEY
참조 무결성 외래키 값은 참조하는 테이블에 있는 값이거나 NULL FOREIGN KEY ... REFERENCES
키 무결성 후보키 값은 중복될 수 없음 UNIQUE

참조 무결성을 지키기 위한 옵션 (부모 행을 지우거나 바꿀 때)
RESTRICT / NO ACTION 자식이 있으면 거부 (기본)
CASCADE 자식도 같이 삭제/변경
SET NULL 자식의 외래키를 NULL 로
SET DEFAULT 자식의 외래키를 기본값으로
→ ddl/ddl03.sql, ddl/ddl04.sql 에서 자세히


/*---------------------------------------------*/
6. 관계 연산
- 릴레이션을 입력으로 받아 새 릴레이션을 결과로 만드는 연산
- 관계 대수(절차적, 어떻게) / 관계 해석(비절차적, 무엇을) → SQL 의 이론적 바탕
- 4장 관계 대수에서 계속


/*---------------------------------------------*/
-- 간단 실습 (univDB)

-- 차수 : 학생 테이블의 속성 개수
select count(*) 차수
from information_schema.columns
where table_name = '학생';

-- 카디널리티 : 학생 테이블의 튜플 개수
select count(*) 카디널리티 from 학생;

-- 후보키 찾기 : 값이 전부 다른가? (행 개수 = 중복 제거한 개수)
select count(*), count(distinct 학번), count(distinct 이름), count(distinct 휴대폰번호)
from 학생;
-- 이름은 홍길동 2명 → 키가 될 수 없음
-- 휴대폰번호는 지금은 중복이 없지만 NULL 이 있음 → 기본키로는 부적합 (대체키 UNIQUE 후보)

-- 수강 테이블의 기본키 = (학번, 과목번호) 두 속성을 합친 복합키
select 학번, 과목번호, count(*)
from 수강
group by 학번, 과목번호;

-- 개체 무결성 확인 : 기본키 중복 → 오류
insert into 학생 values ('s001', '중복학생', null, 1, 20, '남', null, '컴퓨터');
-- ERROR: duplicate key value violates unique constraint "학생_pkey"

-- 개체 무결성 확인 : 기본키 NULL → 오류
insert into 학생 values (null, '키없는학생', null, 1, 20, '남', null, '컴퓨터');
-- ERROR: null value in column "학번" ... violates not-null constraint

-- 참조 무결성 : 지금 수강 테이블은 외래키가 없어서 없는 학생도 들어감
insert into 수강 values ('s999', 'c001', '2024-03-02', 0, 0, null);
select * from 수강 where 학번 = 's999'; -- 들어감 (문제!)
delete from 수강 where 학번 = 's999';

-- 외래키를 지정하면 DBMS 가 막아 줌
alter table 수강 add constraint fk_수강_학번 foreign key (학번) references 학생(학번);
insert into 수강 values ('s999', 'c001', '2024-03-02', 0, 0, null);
-- ERROR: insert or update on table "수강" violates foreign key constraint "fk_수강_학번"

-- 실습 후 원래대로 (교재 univDB 는 외래키 없이 사용)
alter table 수강 drop constraint fk_수강_학번;