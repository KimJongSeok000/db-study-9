1. student 테이블을 참고해서 진행하세요.
학생들의 이름과 주민번호, 생일 그리고  jumin, birthday 참고해서 태어난 날짜별로 분기를 표시하는 쿼리를 작성하세요.
태어난 월에 따라서 각 분기로 표시
1~3 1분기
4~6 2분기
7~9 3분기
10~12 4분기

select
	name, jumin, to_char(birthday, 'yy/mm/dd') "birthday", to_char(birthday, 'q') || '분기' "분기",
	case
		when to_char(birthday, 'mm') in ('1', '2', '3') then '1분기'
		when to_char(birthday, 'mm') in ('4', '5', '6') then '2분기'
		when to_char(birthday, 'mm') in ('7', '8', '9') then '3분기'
		else '4분기'
	end,
	case
		when extract('month' from birthday) in (1, 2, 3) then '1분기'
		when extract('month' from birthday) between 4 and 6 then '2분기'
		when extract('month' from birthday) <=9 then '3분기'
		else '4분기'
	end,
from student
order by 분기;


2.
emp 테이블을 조회하여 empno , ename , sal , LEVEL(급여등급)을 출력하세요.
단 급여등급은 sal 을 기준으로
1 - 1000 이면 Level 1,
1001 - 2000 이면 Level 2,
2001 - 3000 이면 Level 3,
3001 - 4000 이면 Level 4 ,
4001 보다 많으면 Level 5 로 출력하세요.

select
	empno, ename, sal,
	CASE
		when sal >= 1 and sal <=1000 then 'Level 1'
		when sal >= 1001 and sal <= 2000 then 'Level 2'
		when sal >= 2001 and sal <= 3000 then 'Level 3'
		when sal >= 3001 and sal <= 4000 then 'Level 4'
		when sal > 4001 then 'Level 5'
	end 급여등급,
	case
		when sal between 1 and 1000 then 'Level 1'
		when (sal >= 1001 and sal <= 2000) then 'Level 2'
		when sal <= 3000 then 'Level 3'
		when sal between 3001 and 4000 then 'Level 4'
		else 'Level 5'
	end
from emp
order by 급여등급, sal;
