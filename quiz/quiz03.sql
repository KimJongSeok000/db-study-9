
1. dept 테이블을 활용하여 아래와 같은 결과를 만드는 쿼리를 작성하세요
select
	deptno AS "부서번호",
	dname AS "부서이름",
	loc AS "위치"
from dept;
-- AS 생략 가능

2. professor 테이블을 활용하여 아래와 같은 결과를 만드는 쿼리를 작성하세요
select
	name || '(' || id || ')' AS "교수정보",
	position AS "POSITION",
	hiredate AS "입사일자",
	email AS "이메일"
from professor;
-- AS 생략 가능
