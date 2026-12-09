RDBMS Postgresql

---------------------
JOIN 조인

-> JOIN 기준 -> 해당 기준을 연결하여 여러 테이블 데이터를 합쳐서 조회

SELECT * FROM emp; -- deptno 부서번호
select * from dept; -- 부서정보 테이블. deptno 컬럼 식별자

select *
-- from emp A, dept B
from emp E, dept D
where -- join 기준 조건
	E.deptno = D.deptno

select E.empno, E.ename, E.sal, D.deptno, D.dname, D.loc 
from emp E, dept D
where E.deptno = D.deptno;

select E.empno, E.ename, E.sal, D.deptno, D.dname, D.loc 
from emp E INNER JOIN dept D
ON E.deptno = D.deptno; -- 위와 현 방식은 동일한 조회쿼리

-- emp, dept 조인 + 부서 번호가 20, 30번 부서만 조회
select E.empno, E.ename, E.sal, D.deptno, D.dname, D.loc 
from emp E, dept D
where E.deptno = D.deptno -- 조인조건
	and e.deptno in (20 ,30);

select E.empno, E.ename, E.sal, D.deptno, D.dname, D.loc 
from emp E INNER JOIN dept D
ON E.deptno = D.deptno
where E.deptno in (20, 30);

------------------------
select *
from emp e, dept d;
-- 조인 조선 없음 -> 카티션 곱
------------------------

select * from student;
select * from professor;

select s.name 학생명, p.name 교수명, s.studno 학생번호, p.profno 교수번호
from student s, professor p
where s.profno = p.profno;

select s.name 학생명, p.name 교수명, s.studno 학생번호, p.profno 교수번호
from student s inner join professor p
on s.profno = p.profno;

/***************************/
INNER JOIN vs OUTER JOIN

select s.name 학생명, p.name 교수명, s.studno 학생번호, p.profno 교수번호
from student s, professor p
where s.profno = p.profno;

select COUNT(*) --> 15개
from student s, professor p
where s.profno = p.profno;

select COUNT(*) from student; -- 20명. 단 profno이 null인게 5명
select COUNT(*) from professor; -- 16명

select * from student;

--------------
INNER JOIN -> 조인 기준에 따라서 합침(profno이 같은가?) -> profno가 null이면 합칩 불가 -> 제외됨
INNER JOIN시 null은 제외됨

OUTER JOIN -> 합치는 기준이 NULL인 데이터(행)도 그대로 보존해서 합침

select *
-- from student s LEFT OUTER JOIN professor p
-- from professor p LEFT OUTER JOIN student s
-- from professor p RIGHT OUTER JOIN student s
from student s RIGHT OUTER JOIN professor p
on s.profno = p.profno

-- join 결과 갯수
select COUNT(*) from student; -- 20명
select COUNT(*) from professor; -- 16명

-- INNER
select COUNT(*) --> 15개	20명중 5개가 NULL
from student s, professor p
where s.profno = p.profno;

-- OUTER
select COUNT(*) --> 20개	20명중 5개 NULL 보존. N:1의 관계
from student s LEFT OUTER JOIN professor p
ON s.profno = p.profno;

select COUNT(*) --> 22개	학생이 20명 교수 16명. 1:N의 관계, 학생 profno와 중복되는 profssor로 인해 행이 증가
from professor p LEFT OUTER JOIN student s
ON s.profno = p.profno;
-- 교수는 16명 -> 지도학생이 없는(null) 보조너 + 조인 조건에 맞춰서 교수 데이터가 복제되면서 조인

select * 
from professor p LEFT OUTER JOIN student s
ON s.profno = p.profno
order by p.profno;

-- 지도학생이 없는 교수의 수는?
select count(*)
from professor p LEFT OUTER JOIN student s
ON s.profno = p.profno
where s.studno is null -- 7명

-----------------------
FULL OUTER JOIN : 양쪽 모두 유지

select *
from professor p FULL OUTER JOIN student s
ON s.profno = p.profno

