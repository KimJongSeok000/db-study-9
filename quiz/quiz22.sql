
emp2 dept2 테이블을 참고하여,

'AL Pacino'와 "같은 지역"에서
근무하는 직원들의 평균 연봉보다
많이 받는 직원들의 사번, 이름, 부서번호, 부서이름, 근무지역, 급여 를 출력하세요.

select * from emp2;
select * from dept2;

select e.empno, e.name, e.deptno, d.dname, d.area, e.pay
from emp2 e join dept2 d on e.deptno = d.dcode
where e.pay > (select avg(e2.pay) from emp2 e2 join dept2 d2 on e2.deptno = d2.dcode
				where d2.area = (select d3.area from emp2 e3 join dept2 d3 on e3.deptno = d3.dcode
				where e3.name = 'AL Pacino'));

-- 강의내용
-- 알파치노 -> 어느 부서 -> 어디 지역 -> 지역에 속한 부서들 -> 직원들 평균연봉 -> 그보다 많이 받는

select deptno from emp2
where name = 'AL Pacino'

select * from dept2;

select area from emp2 e, dept2 d
where e.name = 'AL Pacino'
and e.deptno = d.dcode;

select empno, name, deptno, dname, area, pay
from emp2 e, dept2 d
where e.deptno = d.dcode
and pay > (select avg(pay) from emp2 where deptno in (select dcode from dept2
													where area = (select area from dept2
														where dcode = (select deptno from emp2
															where name = 'AL Pacino'))));

