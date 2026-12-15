/*---------------------------------------------
  CHAPTER 08 정규화 (Normalization)
---------------------------------------------*/

/*
1. 이상 현상 (anomaly)

- 잘못 설계된 테이블(여러 의미를 한 테이블에 몰아넣은 것)에 INSERT / UPDATE / DELETE 할 때 생기는 문제
- SELECT 에서는 문제가 없음

삽입 이상(insertion anomaly) : 원하는 데이터만 넣을 수 없고, 필요 없는 데이터(NULL 등)를 같이 넣어야 함
갱신 이상(update anomaly)    : 중복된 값 중 일부만 고치면 데이터가 서로 맞지 않게 됨
삭제 이상(deletion anomaly)  : 한 행을 지웠더니 지우면 안 되는 다른 정보까지 사라짐

원인 : 연관성이 다른 속성들을 하나의 릴레이션에 함께 표현했기 때문
해결 : 정규화 = 하나의 릴레이션에는 하나의 의미(종속성)만 담기도록 테이블을 나누는 것 (무손실 분해)


2. 함수 종속성 (FD, Functional Dependency)

X → Y   : X 값이 정해지면 Y 값이 하나로 정해짐   (X 결정자, Y 종속자)
    학번 → 이름          학번을 알면 이름을 알 수 있음
    (학번, 과목번호) → 성적
    과목번호 → 개설학과

완전 함수 종속 : 기본키 전체가 있어야 결정됨          (학번, 과목번호) → 성적
부분 함수 종속 : 기본키 일부만으로도 결정됨            (학번, 과목번호) 중 과목번호 → 개설학과
이행 함수 종속 : X → Y, Y → Z 이면 X → Z (일반 속성이 다른 일반 속성을 결정)
                과목번호 → 개설학과 → 학과장


3. 정규형 (NF, Normal Form)

제1정규형 (1NF)  모든 속성 값이 원자값 (한 칸에 값 하나)
제2정규형 (2NF)  1NF + 부분 함수 종속 제거 (기본키 일부에만 종속된 속성을 분리)
제3정규형 (3NF)  2NF + 이행 함수 종속 제거 (일반 속성끼리의 종속을 분리)
보이스코드(BCNF)  3NF + 모든 결정자가 후보키 (기본키가 아닌 결정자를 분리)
    (4NF, 5NF 도 있지만 실무에서는 보통 3NF 또는 BCNF 까지)

무손실 분해 : 나눈 테이블을 다시 JOIN 하면 원래 테이블과 똑같이 복원되어야 함
             → 결정자를 양쪽에 남겨서 외래키로 연결

반정규화(denormalization) : 조회 성능을 위해 일부러 중복을 허용하는 것
    예) 주문 테이블에 상품명을 같이 저장, 게시글 테이블에 댓글 수 컬럼 추가
    → 정규화를 먼저 하고, 필요한 곳만 의도적으로
*/


/*---------------------------------------------*/
-- 실습 : 교재 8장 예제와 같은 구조 (학생 수강 + 과목 개설학과 + 학과장)

DROP TABLE IF EXISTS 정규_수강1, 정규_수강2, 정규_과목1, 정규_과목2, 정규_학과, 정규_수강4, 정규_수강5, 정규_교수;

-- 0) 제1정규형 위반 : 한 칸에 여러 값
SELECT *
FROM (VALUES ('s001', 'c001, c002, c003'), ('s002', 'c002')) AS t(학번, 수강과목);
-- → 'c002 를 수강한 학생' 을 찾기 어려움 (LIKE '%c002%' ...), 과목별 성적을 넣을 곳이 없음
-- → 한 행에 값 하나씩으로 나누면 제1정규형


-- 1) 제1정규형 테이블 : 기본키 (학번, 과목번호)
CREATE TABLE 정규_수강1 (
    학번 char(4),
    과목번호 char(4),
    성적 int,
    개설학과 varchar(20),
    학과장 varchar(20),
    PRIMARY KEY (학번, 과목번호)
);

INSERT INTO 정규_수강1 VALUES
    ('s001', 'c001', 90, '컴퓨터', '박유찬'),
    ('s001', 'c002', 85, '경영',   '김철수'),
    ('s002', 'c002', 70, '경영',   '김철수'),
    ('s002', 'c003', 80, '컴퓨터', '박유찬'),
    ('s003', 'c001', 95, '컴퓨터', '박유찬'),
    ('s003', 'c004', 75, '수학',   '이영희');

SELECT * FROM 정규_수강1;

-- 함수 종속 확인 : 과목번호가 같으면 개설학과도 항상 같은가? (과목번호 → 개설학과)
SELECT 과목번호, COUNT(DISTINCT 개설학과) FROM 정규_수강1 GROUP BY 과목번호;

-- 삽입 이상 : 새 과목 c006(통계학과)만 등록하고 싶은데, 수강한 학생이 없으면 기본키(학번)가 없어서 불가
INSERT INTO 정규_수강1 (과목번호, 개설학과, 학과장) VALUES ('c006', '통계', '홍장미');
-- ERROR : null value in column "학번" violates not-null constraint

-- 갱신 이상 : 컴퓨터학과 학과장 변경 → 3행을 다 고쳐야 함. 1행만 고치면?
UPDATE 정규_수강1 SET 학과장 = '홍길동' WHERE 학번 = 's001' AND 과목번호 = 'c001';
SELECT DISTINCT 개설학과, 학과장 FROM 정규_수강1;     -- 컴퓨터학과 학과장이 두 명 (불일치)
UPDATE 정규_수강1 SET 학과장 = '박유찬' WHERE 개설학과 = '컴퓨터';   -- 원래대로

-- 삭제 이상 : s003 이 c004 수강 취소 → 수학과 학과장 정보까지 사라짐
BEGIN;
DELETE FROM 정규_수강1 WHERE 학번 = 's003' AND 과목번호 = 'c004';
SELECT DISTINCT 개설학과, 학과장 FROM 정규_수강1;     -- 수학과 정보 없음
ROLLBACK;


-- 2) 제2정규형 : 부분 함수 종속 제거
--    (학번, 과목번호) → 성적          완전 종속 → 정규_수강2
--    과목번호 → 개설학과, 학과장      부분 종속 → 정규_과목1 로 분리 (과목번호는 양쪽에 남김)

CREATE TABLE 정규_과목1 AS SELECT DISTINCT 과목번호, 개설학과, 학과장 FROM 정규_수강1;
ALTER TABLE 정규_과목1 ADD PRIMARY KEY (과목번호);

CREATE TABLE 정규_수강2 AS SELECT 학번, 과목번호, 성적 FROM 정규_수강1;
ALTER TABLE 정규_수강2 ADD PRIMARY KEY (학번, 과목번호);
ALTER TABLE 정규_수강2 ADD FOREIGN KEY (과목번호) REFERENCES 정규_과목1(과목번호);

SELECT * FROM 정규_과목1;
SELECT * FROM 정규_수강2;

-- 삽입 이상 해결 : 수강생 없이 과목만 등록 가능
INSERT INTO 정규_과목1 VALUES ('c006', '통계', '홍장미');

-- 하지만 아직 남은 문제 : 과목번호 → 개설학과 → 학과장 (이행 종속)
-- 컴퓨터학과 학과장이 c001, c003 두 행에 중복. 학과만 있고 과목이 없는 학과는 저장 불가


-- 3) 제3정규형 : 이행 함수 종속 제거
--    과목번호 → 개설학과   → 정규_과목2
--    개설학과 → 학과장     → 정규_학과

CREATE TABLE 정규_학과 AS SELECT DISTINCT 개설학과 AS 학과, 학과장 FROM 정규_과목1;
ALTER TABLE 정규_학과 ADD PRIMARY KEY (학과);

CREATE TABLE 정규_과목2 AS SELECT 과목번호, 개설학과 FROM 정규_과목1;
ALTER TABLE 정규_과목2 ADD PRIMARY KEY (과목번호);
ALTER TABLE 정규_과목2 ADD FOREIGN KEY (개설학과) REFERENCES 정규_학과(학과);

SELECT * FROM 정규_학과;
SELECT * FROM 정규_과목2;

-- 갱신 이상 해결 : 학과장 변경은 한 행만
UPDATE 정규_학과 SET 학과장 = '홍길동' WHERE 학과 = '컴퓨터';
UPDATE 정규_학과 SET 학과장 = '박유찬' WHERE 학과 = '컴퓨터';

-- 무손실 분해 확인 : 다시 JOIN 하면 원래 정규_수강1 과 같은 결과
SELECT s.학번, s.과목번호, s.성적, c.개설학과, d.학과장
FROM 정규_수강2 s
    JOIN 정규_과목2 c ON s.과목번호 = c.과목번호
    JOIN 정규_학과 d ON c.개설학과 = d.학과
ORDER BY s.학번, s.과목번호;

-- 원본과 비교 (차집합이 비어 있으면 같음)
SELECT 학번, 과목번호, 성적, 개설학과, 학과장 FROM 정규_수강1
EXCEPT
SELECT s.학번, s.과목번호, s.성적, c.개설학과, d.학과장
FROM 정규_수강2 s JOIN 정규_과목2 c ON s.과목번호 = c.과목번호 JOIN 정규_학과 d ON c.개설학과 = d.학과;


-- 4) 보이스코드 정규형 (BCNF)
--    규칙 : 학생은 과목마다 교수 1명에게 수강, 교수는 한 과목만 담당
--    기본키 (학번, 과목번호),  (학번, 과목번호) → 교수,  교수 → 과목번호 (교수는 기본키가 아닌데 결정자!)

CREATE TABLE 정규_수강4 (
    학번 char(4),
    과목번호 char(4),
    교수 char(4),
    PRIMARY KEY (학번, 과목번호)
);
INSERT INTO 정규_수강4 VALUES
    ('s001', 'c001', 'p001'),
    ('s001', 'c002', 'p002'),
    ('s002', 'c002', 'p002'),
    ('s002', 'c001', 'p003'),     -- c001 은 p001, p003 두 교수가 담당
    ('s003', 'c001', 'p001');

-- 문제 : p004 교수가 c004 를 담당한다는 사실만 넣을 수 없음 (삽입 이상)
--        s002 가 c001 수강 취소 → p003 이 c001 담당이라는 정보도 사라짐 (삭제 이상)

-- 해결 : 결정자(교수)를 기본키로 하는 테이블로 분리
CREATE TABLE 정규_교수 AS SELECT DISTINCT 교수, 과목번호 FROM 정규_수강4;
ALTER TABLE 정규_교수 ADD PRIMARY KEY (교수);

CREATE TABLE 정규_수강5 AS SELECT 학번, 교수 FROM 정규_수강4;
ALTER TABLE 정규_수강5 ADD PRIMARY KEY (학번, 교수);
ALTER TABLE 정규_수강5 ADD FOREIGN KEY (교수) REFERENCES 정규_교수(교수);

INSERT INTO 정규_교수 VALUES ('p004', 'c004');      -- 이제 가능
SELECT * FROM 정규_교수;
SELECT * FROM 정규_수강5;

-- 복원
SELECT s.학번, p.과목번호, s.교수
FROM 정규_수강5 s JOIN 정규_교수 p ON s.교수 = p.교수;


/*---------------------------------------------*/
-- 기존 실습 테이블에서 찾아보기

-- emp + dept 는 이미 정규화된 구조 : 부서이름, 위치를 emp 에 반복 저장하지 않음
SELECT e.ename, d.dname, d.loc FROM emp e JOIN dept d ON e.deptno = d.deptno;

-- panmae(판매)에는 상품명이 없고 p_code 만 → 상품명은 product 에서 (정규화)
-- panmae.p_total(판매금액) = 수량 * 가격 → 계산할 수 있는 값을 저장 (반정규화 : 조회 편의)
SELECT p.p_date, p.p_qty, pr.p_price, p.p_total, p.p_qty * pr.p_price 계산금액
FROM panmae p JOIN product pr ON p.p_code = pr.p_code;


-- 정리
DROP TABLE IF EXISTS 정규_수강1, 정규_수강2, 정규_과목1, 정규_과목2, 정규_학과, 정규_수강4, 정규_수강5, 정규_교수;
