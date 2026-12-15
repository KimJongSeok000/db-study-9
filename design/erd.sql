/*---------------------------------------------
  CHAPTER 09 E-R 모델
---------------------------------------------*/

/*
1. E-R 모델 (Entity-Relationship model)

- 1976년 P. Chen 제안. 현실 세계를 개체(Entity)와 관계(Relationship)로 표현하는 개념적 데이터 모델
- 그림으로 그린 것 = E-R 다이어그램 (ERD)
- 데이터베이스 설계 순서 : 요구사항 분석 → 개념적 설계(ERD) → 논리적 설계(테이블) → 물리적 설계(인덱스, 타입)
                                           ^^^^^^^^^^^^^^^^ 9장          ^^^^^^^^^^^^^^^^ 10장

표기법 (Chen 표기법, 교재)
    □ 사각형     개체 (entity)          학생, 과목, 교수
    ◇ 마름모     관계 (relationship)    수강, 지도
    ○ 타원       속성 (attribute)       이름, 학년
    ○ 밑줄       키 속성                학번
    ◎ 이중타원   다중값 속성            취미 (여러 개)
    ⊙ 점선타원   유도 속성              나이 (생년월일로 계산 가능)
    ▣ 이중사각형 약한 개체              침대 (병실이 있어야 존재)
    ◈ 이중마름모 식별 관계              (약한 개체와 소유 개체의 관계)
    ─ 선         연결, 1 / n / m 으로 관계 유형 표시

    실무에서는 IE(Information Engineering, 까마귀발) 표기법을 많이 씀 → pgAdmin ERD Tool, ERDCloud, dbdiagram.io 등


2. 개체 (entity)

- 저장할 가치가 있는 사람, 사물, 개념, 사건    학생, 과목, 주문, 수강신청
- 개체 타입(스키마, 틀) / 개체 인스턴스(실제 하나하나 : '김연아' 학생) / 개체 집합(인스턴스 모음)
- 강한 개체 : 혼자 존재 가능 (학생)
- 약한 개체 : 다른 개체(소유 개체)가 있어야 존재, 자기 키만으로 구분 안 됨
             예) 부양가족(사원이 있어야 함), 침대(병실번호 + 침대번호로 구분)

3. 속성 (attribute)

단일 속성   / 복합 속성     : 더 나눌 수 없음(학년) / 나눌 수 있음(주소 = 시 + 구 + 상세주소)
단일값 속성 / 다중값 속성   : 값 하나(이름) / 여러 개(취미, 전화번호들) → 테이블로 분리
저장 속성   / 유도 속성     : 저장(생년월일) / 계산으로 얻음(나이, 총점)
키 속성                     : 개체를 구분하는 속성(학번)
NULL 속성                   : 값이 없을 수 있음(휴대폰번호)

4. 관계 (relationship)

- 개체와 개체 사이의 연관성. 관계도 속성을 가질 수 있음 (수강 관계의 성적, 신청날짜)

관계의 유형 (최대 사상 수, cardinality)
    1 : 1    한 사원 - 한 사원증
    1 : n    한 학과 - 여러 학생          (가장 많음)
    m : n    여러 학생 - 여러 과목         → 테이블로 만들 때 관계 테이블(수강)이 따로 생김

최소 사상 수 (참여 제약)
    전체 참여 : 모든 인스턴스가 반드시 관계에 참여 (모든 학생은 학과에 소속) → 이중선, 외래키 NOT NULL
    부분 참여 : 참여하지 않을 수도 있음 (지도교수가 없는 학생)              → 외래키 NULL 허용
    (최소, 최대) 표기 : 학생 (1, 1) — 소속 — (0, n) 학과

관계 차수
    1진(순환) 관계 : 같은 개체끼리   사원 - 관리 - 사원 (emp.mgr), 의사 - 지도 - 의사
    2진 관계       : 두 개체        학생 - 수강 - 과목
    3진 관계       : 세 개체        교수 - 강의 - 과목 - 강의실

관계 종속성
    식별 관계   : 부모의 키가 자식 키의 일부가 됨 (병실 - 침대)
    비식별 관계 : 부모의 키가 자식의 일반 속성(외래키)이 됨 (학과 - 학생)

IS-A 관계 (상위/하위 개체)
    의사 ─ 전문의 / 전공의 : 공통 속성은 상위 개체, 다른 속성은 하위 개체


5. 기존 실습 테이블을 E-R 로 보기

    [dept] 1 ──< 소속 >── n [emp]          dept.deptno ← emp.deptno (외래키)
    [emp]  1 ──< 관리 >── n [emp]          emp.empno ← emp.mgr (순환 관계)
    [professor] 1 ──< 지도 >── n [student]  professor.profno ← student.profno (부분 참여 : NULL 가능)
    [student] m ──< 수강 >── n [과목]       → 수강 테이블 (학번, 과목번호, 성적 ...)
*/


/*---------------------------------------------*/
-- 간단 실습

-- 1 : n  학과(department) 1 — n 교수(professor)
SELECT d.dname, COUNT(p.profno) 교수수
FROM department d LEFT JOIN professor p ON d.deptno = p.deptno
GROUP BY d.dname;

-- 순환 관계 : 사원 - 관리 - 사원 (자기 자신 테이블 조인)
SELECT e.ename 사원, m.ename 관리자
FROM emp e LEFT JOIN emp m ON e.mgr = m.empno;

-- 부분 참여 : 지도교수가 없는 학생 (외래키 NULL)
SELECT name, profno FROM student WHERE profno IS NULL;

-- m : n  학생 m — 수강 — n 과목 (univDB) : 관계 테이블 수강이 두 개체를 이어 줌
SELECT 학생.이름, 과목.이름 과목명, 수강.기말성적
FROM 학생
    JOIN 수강 ON 학생.학번 = 수강.학번
    JOIN 과목 ON 수강.과목번호 = 과목.과목번호
ORDER BY 학생.이름;

-- 다중값 속성 → 테이블로 분리 : 학생의 취미가 여러 개라면
DROP TABLE IF EXISTS 학생취미;
CREATE TABLE 학생취미 (
    학번 char(4) REFERENCES 학생(학번),
    취미 varchar(20),
    PRIMARY KEY (학번, 취미)
);
INSERT INTO 학생취미 VALUES ('s001', '피겨'), ('s001', '독서'), ('s002', '등산');
SELECT 학생.이름, string_agg(취미, ', ') 취미목록      -- 여러 행을 문자열 하나로 (오라클 LISTAGG)
FROM 학생 JOIN 학생취미 ON 학생.학번 = 학생취미.학번
GROUP BY 학생.이름;
DROP TABLE 학생취미;

-- 유도 속성 : 저장하지 않고 계산 (나이 ← birthday)
SELECT name, birthday, extract(year from age(current_date, birthday)) 만나이 FROM student;
