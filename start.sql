--sql query 작성 영역
-- 한줄주석
/*
여러줄
주석
처리
*/

/*-------------------------------*/
DB(DataBase) 데이터가 저장되는 공간(개념)
DBMS(DataBase Management System) 데이터베이스 관리 시스템
    - 종류 : Oracle, MySQL, MariaDB, PostgreSQL, MS SQL Server, SQLite ...
    - 이번 수업 : PostgreSQL (무료, 오픈소스, 실무/AI 서비스에서 많이 사용 - pgvector 등)
    - 교재 : MySQL 기준 → 수업에서는 PostgreSQL 문법으로 바꿔서 진행

PC -> Windows OS -> PostgreSQL DBMS  <- 접속 도구/툴(VS Code 확장, pgAdmin, DBeaver, psql etc)로 사용자가 접속 후 사용
                                (SQL 쿼리문을 사용해서 DB 데이터를 사용/조작)


/*-------------------------------*/
PostgreSQL 설치 (Windows)
1. https://www.postgresql.org/download/windows/ → Download the installer (EDB 설치 파일)
2. 설치 구성요소 : PostgreSQL Server, pgAdmin 4, Command Line Tools 체크
3. 슈퍼유저(postgres) 비밀번호 입력 → 꼭 기억하기 (수업 : 1234 등 간단하게)
4. 포트 : 5432 (기본값 그대로)
5. Locale : Default locale (또는 Korean, Korea)
6. Stack Builder 는 설치하지 않아도 됨 (체크 해제)


접속 방법 1 : pgAdmin 4
1. pgAdmin 4 실행 → Servers → PostgreSQL 17 → 비밀번호 입력
2. Databases 우클릭 → Create → Database... → 이름 : dbstudy
3. dbstudy 선택 → 상단 Tools → Query Tool
4. 쿼리 작성 후 실행 : F5 (전체 또는 드래그한 부분만)

접속 방법 2 : VS Code 확장
1. 확장(Extensions) 검색 : PostgreSQL (게시자 Microsoft) 설치
2. 왼쪽 코끼리 아이콘 → Add Connection
    Server name : localhost
    Port        : 5432
    User name   : postgres
    Password    : 설치 때 입력한 비밀번호
    Database    : dbstudy (먼저 pgAdmin 에서 만들거나 아래 쿼리로 생성)
3. .sql 파일을 열고 오른쪽 위 연결 선택 → 실행할 부분 드래그 → 오른쪽 위 ▶ (Run) 버튼
    (단축키는 확장 버전에 따라 다르므로 수업 때 화면에서 확인)


/*-------------------------------*/
-- 접속 확인 쿼리
SELECT version();                          -- PostgreSQL 버전
SELECT current_date, current_time, now();  -- 현재 날짜, 시간
SELECT current_user;                       -- 현재 접속 사용자
SELECT current_database();                 -- 현재 접속한 데이터베이스

-- 데이터베이스 만들기 (postgres DB 에 접속한 상태에서 실행)
CREATE DATABASE dbstudy;
-- 이후 접속 대상을 dbstudy 로 바꿔서 사용
-- PostgreSQL 은 MySQL 의 USE dbstudy; 같은 명령이 없음 → 접속(연결)을 바꿔야 함


/*-------------------------------*/
* 접속 계정 (수업용)
id : postgres
pw : 설치 때 입력한 비밀번호
db : dbstudy

SQL (쿼리문)
Structured Query Language

DB 사용/조작 -> 데이터 조작 명령 (쿼리문을 작성해서...)
CRUD
Create  생성
Read    조회(읽기)
Update  수정
Delete  삭제

SQL 작성 규칙
- 키워드(SELECT, FROM ...)는 대소문자 구분 없음
- 문장 끝은 ; (세미콜론)
- 문자는 작은따옴표 '문자'
- 테이블명/컬럼명은 소문자로 저장됨 (EMP → emp)

