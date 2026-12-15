/*---------------------------------------------
  CHAPTER 10 데이터베이스 설계 (병원 DB)
---------------------------------------------*/

/*
1. 데이터베이스 설계 과정

    ① 요구사항 분석   : 사용자 인터뷰, 업무 문서 → 요구사항 명세서 (문장)
    ② 개념적 설계     : 명세서에서 개체/관계/속성을 뽑아 E-R 다이어그램 작성 (DBMS 와 무관)
    ③ 논리적 설계     : E-R 다이어그램 → 테이블(릴레이션) 스키마로 변환 + 정규화 (관계형 모델)
    ④ 물리적 설계     : 데이터 타입, 인덱스, 저장 방식 결정 (DBMS 에 맞게)
    ⑤ 구현            : CREATE TABLE 실행, 데이터 입력
    → 한 번에 끝나지 않고 반복하면서 다듬음

2. 요구사항 명세서에서 E-R 요소 찾기
    명사 중 저장할 대상          → 개체   (의사, 환자, 병실 ...)
    개체를 설명하는 명사         → 속성   (이름, 연락처, 층 ...)
    개체와 개체를 잇는 동사      → 관계   (소속된다, 진료한다, 입원한다 ...)
    "~마다", "여러", "하나의"    → 관계 유형 (1:1, 1:n, m:n)

3. 병원 DB 요구사항 (교재 10장 요약)
    - 의사는 의사번호, 이름, 진료과목을 가지며 의사번호로 구분한다
    - 의사는 하나의 진료과에 소속되며 배정날짜를 기록한다. 진료과는 과번호, 과이름을 가진다
    - 선배 의사 한 명이 여러 후배 의사를 지도하며 지도 시간을 기록한다
    - 의사는 전문의와 전공의로 구분한다. 전문의는 근무기간, 전공의는 수련기간을 가진다
    - 의사는 여러 환자를 진료하고 환자는 여러 의사에게 진료받을 수 있다. 진료날짜, 진료내용을 기록한다
    - 환자는 주민등록번호, 이름, 나이, 연락처를 가진다
    - 간병인 한 명은 환자 한 명을 간병하며 간병일수를 기록한다. 간병인은 전화번호, 이름, 경력연수를 가진다
    - 환자는 병실에 입원/퇴원하며 입원날짜, 퇴원날짜를 기록한다. 병실은 병실번호, 건물명, 층, 수용인원을 가진다
    - 병실은 여러 침대를 보유한다. 침대는 병실 안에서 침대일련번호로 구분하며 침대종류, 청결상태를 가진다

4. 개념적 설계 결과 (E-R 다이어그램)

    [진료과] 1 ──<소속(배정날짜)>── n [의사] ─┬─ 1 <지도(시간)> n ─┐ (순환)
                                              └──────────────────────┘
                                       [의사] ── IS-A ── [전문의] / [전공의]
    [의사] m ──<진료(진료날짜, 진료내용)>── n [환자]
    [간병인] 1 ──<간병(간병일수)>── 1 [환자]
    [환자] m ──<입원(입원날짜)>── n [병실],  [환자] m ──<퇴원(퇴원날짜)>── n [병실]
    [병실] 1 ══<<보유>>══ n [[침대]]   (침대 = 약한 개체, 식별 관계)

5. 논리적 설계 : E-R → 테이블 변환 규칙
    개체          → 테이블 1개, 키 속성 → 기본키
    1 : n 관계    → n 쪽 테이블에 1 쪽 기본키를 외래키로 추가 (관계 속성도 n 쪽에)
    1 : 1 관계    → 어느 한쪽에 외래키 + UNIQUE (보통 필수 참여 쪽에)
    m : n 관계    → 관계 테이블을 새로 만들고, 양쪽 기본키를 외래키로 (합쳐서 기본키) + 관계 속성
    순환 관계     → 같은 테이블의 기본키를 참조하는 외래키 (emp.mgr 처럼)
    약한 개체     → 소유 개체의 기본키 + 자기 부분키 를 합쳐서 기본키
    IS-A          → 하위 개체 테이블의 기본키 = 상위 개체 기본키 (동시에 외래키)
    다중값 속성   → 별도 테이블

6. ERwin 대신 pgAdmin ERD Tool 사용
    - 이미 만든 테이블로 그리기 : pgAdmin 왼쪽 트리에서 dbstudy 우클릭 → ERD For Database
    - 새로 그리기 : 상단 메뉴 Tools → ERD Tool → 테이블 추가, 컬럼/기본키 입력, 관계(1:N, M:N) 연결
    - 그린 ERD → 상단 Generate SQL 버튼 → CREATE TABLE 문이 자동 생성 → Query Tool 에서 실행
    - 표기법 : IE(까마귀발) 표기법  ─┼─ 하나,  ─<  여럿,  ─○ 선택(0 가능)
    (그 밖의 무료 도구 : ERDCloud, dbdiagram.io, DBeaver ER 다이어그램)
*/


/*---------------------------------------------*/
-- 물리적 설계 + 구현 : 병원 DB 테이블 생성 (테이블 이름 앞에 h_)

DROP TABLE IF EXISTS h_침대, h_퇴원, h_입원, h_진료, h_전문의, h_전공의, h_환자, h_간병인, h_병실, h_의사, h_진료과 CASCADE;

CREATE TABLE h_진료과 (
    과번호 char(3) PRIMARY KEY,
    과이름 varchar(20) NOT NULL
);

CREATE TABLE h_의사 (
    의사번호 char(4) PRIMARY KEY,
    이름 varchar(20) NOT NULL,
    진료과목 varchar(20),
    과번호 char(3) NOT NULL REFERENCES h_진료과(과번호),     -- 소속 (n:1) : 모든 의사는 소속 필수 → NOT NULL
    배정날짜 date,                                           -- 소속 관계의 속성
    지도의사번호 char(4) REFERENCES h_의사(의사번호),        -- 지도 (순환 1:n)
    지도시간 int                                             -- 지도 관계의 속성
);

-- IS-A : 하위 개체
CREATE TABLE h_전문의 (
    의사번호 char(4) PRIMARY KEY REFERENCES h_의사(의사번호),
    근무기간 int
);
CREATE TABLE h_전공의 (
    의사번호 char(4) PRIMARY KEY REFERENCES h_의사(의사번호),
    수련기간 int
);

CREATE TABLE h_간병인 (
    전화번호 varchar(13) PRIMARY KEY,
    이름 varchar(20) NOT NULL,
    경력연수 int
);

CREATE TABLE h_환자 (
    주민등록번호 char(14) PRIMARY KEY,
    이름 varchar(20) NOT NULL,
    나이 int,
    연락처 varchar(13),
    간병인전화번호 varchar(13) UNIQUE REFERENCES h_간병인(전화번호),   -- 간병 (1:1) → UNIQUE
    간병일수 int
);

-- 진료 (m:n) → 관계 테이블
CREATE TABLE h_진료 (
    의사번호 char(4) REFERENCES h_의사(의사번호),
    주민등록번호 char(14) REFERENCES h_환자(주민등록번호),
    진료날짜 date,
    진료내용 varchar(100),
    PRIMARY KEY (의사번호, 주민등록번호, 진료날짜)        -- 같은 의사에게 여러 날 진료 가능하도록 날짜까지
);

CREATE TABLE h_병실 (
    병실번호 char(4) PRIMARY KEY,
    건물명 varchar(20),
    층 int,
    수용인원 int CHECK (수용인원 > 0)
);

-- 입원, 퇴원 (m:n) → 관계 테이블 각각
CREATE TABLE h_입원 (
    주민등록번호 char(14) REFERENCES h_환자(주민등록번호),
    병실번호 char(4) REFERENCES h_병실(병실번호),
    입원날짜 date,
    PRIMARY KEY (주민등록번호, 병실번호, 입원날짜)
);
CREATE TABLE h_퇴원 (
    주민등록번호 char(14) REFERENCES h_환자(주민등록번호),
    병실번호 char(4) REFERENCES h_병실(병실번호),
    퇴원날짜 date,
    PRIMARY KEY (주민등록번호, 병실번호, 퇴원날짜)
);
-- (실무에서는 입원 테이블 하나에 입원날짜, 퇴원날짜(NULL 허용)를 같이 두는 경우가 많음)

-- 침대 : 약한 개체 → 기본키 = 병실번호 + 침대일련번호, 병실이 지워지면 침대도 삭제
CREATE TABLE h_침대 (
    병실번호 char(4) REFERENCES h_병실(병실번호) ON DELETE CASCADE,
    침대일련번호 int,
    침대종류 varchar(10),
    청결상태 varchar(10),
    PRIMARY KEY (병실번호, 침대일련번호)
);


/*---------------------------------------------*/
-- 샘플 데이터

INSERT INTO h_진료과 VALUES ('D01', '내과'), ('D02', '외과'), ('D03', '소아과');

INSERT INTO h_의사 VALUES
    ('P001', '김의사', '소화기',   'D01', '2015-03-01', NULL,   NULL),
    ('P002', '이의사', '순환기',   'D01', '2020-03-01', 'P001', 120),
    ('P003', '박의사', '일반외과', 'D02', '2012-09-01', NULL,   NULL),
    ('P004', '최의사', '정형외과', 'D02', '2023-03-01', 'P003', 80),
    ('P005', '정의사', '소아청소년', 'D03', '2024-03-01', 'P001', 40);

INSERT INTO h_전문의 VALUES ('P001', 10), ('P003', 13);
INSERT INTO h_전공의 VALUES ('P002', 4), ('P004', 2), ('P005', 1);

INSERT INTO h_간병인 VALUES ('010-1000-0001', '한간병', 5), ('010-1000-0002', '오간병', 2);

INSERT INTO h_환자 VALUES
    ('800101-1000001', '홍환자', 45, '010-2000-0001', '010-1000-0001', 7),
    ('900202-2000002', '유환자', 35, '010-2000-0002', NULL, NULL),
    ('150303-3000003', '강환자', 10, '010-2000-0003', '010-1000-0002', 3);

INSERT INTO h_진료 VALUES
    ('P001', '800101-1000001', '2026-10-01', '위염'),
    ('P002', '800101-1000001', '2026-10-05', '고혈압'),
    ('P003', '900202-2000002', '2026-10-07', '맹장 수술'),
    ('P005', '150303-3000003', '2026-10-10', '감기'),
    ('P001', '800101-1000001', '2026-10-15', '위염 재진');

INSERT INTO h_병실 VALUES ('R101', '본관', 1, 4), ('R201', '본관', 2, 2), ('R301', '신관', 3, 1);
INSERT INTO h_침대 VALUES ('R101', 1, '일반', '청결'), ('R101', 2, '일반', '청소중'), ('R201', 1, '전동', '청결'), ('R301', 1, '전동', '청결');

INSERT INTO h_입원 VALUES ('800101-1000001', 'R101', '2026-10-05'), ('900202-2000002', 'R201', '2026-10-07');
INSERT INTO h_퇴원 VALUES ('900202-2000002', 'R201', '2026-10-12');


/*---------------------------------------------*/
-- 설계 확인 쿼리

-- 의사와 소속 진료과, 지도의사 (순환 관계 셀프 조인)
SELECT d.의사번호, d.이름, c.과이름, s.이름 지도의사, d.지도시간
FROM h_의사 d
    JOIN h_진료과 c ON d.과번호 = c.과번호
    LEFT JOIN h_의사 s ON d.지도의사번호 = s.의사번호;

-- 전문의 / 전공의 구분 (IS-A)
SELECT d.이름, '전문의' 구분, e.근무기간 기간 FROM h_의사 d JOIN h_전문의 e ON d.의사번호 = e.의사번호
UNION ALL
SELECT d.이름, '전공의', r.수련기간 FROM h_의사 d JOIN h_전공의 r ON d.의사번호 = r.의사번호;

-- 환자별 진료 이력 (m:n)
SELECT p.이름 환자, d.이름 의사, j.진료날짜, j.진료내용
FROM h_진료 j
    JOIN h_환자 p ON j.주민등록번호 = p.주민등록번호
    JOIN h_의사 d ON j.의사번호 = d.의사번호
ORDER BY p.이름, j.진료날짜;

-- 현재 입원 중인 환자 (입원은 있고 퇴원은 없는)
SELECT p.이름, i.병실번호, i.입원날짜
FROM h_입원 i JOIN h_환자 p ON i.주민등록번호 = p.주민등록번호
WHERE NOT EXISTS (SELECT 1 FROM h_퇴원 o
                  WHERE o.주민등록번호 = i.주민등록번호 AND o.병실번호 = i.병실번호);

-- 병실별 침대 수와 청결한 침대 수 (약한 개체)
SELECT r.병실번호, r.건물명, COUNT(b.침대일련번호) 침대수,
       COUNT(*) FILTER (WHERE b.청결상태 = '청결') 청결침대수      -- FILTER : 조건에 맞는 것만 집계 (PostgreSQL)
FROM h_병실 r LEFT JOIN h_침대 b ON r.병실번호 = b.병실번호
GROUP BY r.병실번호, r.건물명
ORDER BY r.병실번호;

-- 무결성 확인 : 간병인 한 명이 두 환자를 맡으면? (1:1 → UNIQUE 위반)
UPDATE h_환자 SET 간병인전화번호 = '010-1000-0001' WHERE 이름 = '유환자';
-- ERROR : duplicate key value violates unique constraint

-- 약한 개체 : 병실을 지우면 침대도 같이 삭제 (ON DELETE CASCADE)
BEGIN;
DELETE FROM h_병실 WHERE 병실번호 = 'R301';
SELECT * FROM h_침대;
ROLLBACK;

-- 외래키 관계 목록 (ERD 의 선에 해당)
SELECT tc.table_name 자식, kcu.column_name 외래키, ccu.table_name 부모
FROM information_schema.table_constraints tc
    JOIN information_schema.key_column_usage kcu ON tc.constraint_name = kcu.constraint_name
    JOIN information_schema.constraint_column_usage ccu ON tc.constraint_name = ccu.constraint_name
WHERE tc.constraint_type = 'FOREIGN KEY' AND tc.table_name LIKE 'h\_%'
ORDER BY 1;

-- 이 상태에서 pgAdmin → dbstudy 우클릭 → ERD For Database 로 그림 확인해 보기
-- 정리할 때 : DROP TABLE IF EXISTS h_침대, h_퇴원, h_입원, h_진료, h_전문의, h_전공의, h_환자, h_간병인, h_병실, h_의사, h_진료과;
