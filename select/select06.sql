단일행 함수 (일반함수)

null 값을 처리
조건에 따라서 처리

COALESCE -> 해당 대상이 NULL일 때 기본값
COALESCE(대상, 기본값)
COALESCE(대상1, 대상2, 대상3...) NULL이 아닌 첫번째 값

select
	sal,
	comm,
	(sal*12) + comm 연봉, -- null 때문에 계산이 안됨
	coalesce(comm, 12345),
	(sal*12) + coalesce(comm, 0) 연봉
from emp;

-- comm이 있으면 sal*12 + comm
-- comm이 null 이면 sal*12
select
	sal,
	comm,
	(sal*12) + comm
from emp
where comm is not null
union all
select
	sal,
	comm,
	sal*12
from emp
where comm is null;

select
	coalesce(null, 10),
	coalesce(5, 10),
	coalesce(null, 10, 20, 30),
	coalesce(null, null, 20, 30);

-- CASE문
CASE 대상
	WHEN 비교값1 THEN 결과1
	WHEN 비교값2 THEN 결과2
	WHEN 비교값3 THEN 결과3
	ELSE 결과4 -- 생략가능 -> null
END

CASE
	WHEN 조건 THEN 결과
	WHEN 조건 THEN 결과
	WHEN 조건 THEN 결과
	ELSE
END

select
	case 10
		when 1 then '1이다'
		when 5 then '5다'
		when 10 then '10이다'
		ELSE '모르겠다'
	end;

select
	deptno,
	CASE deptno
		WHEN 10 THEN '10번 부서다'
		ELSE '10번 부서가 아니다'
	END
from emp;

-- 1, 2 학년은 저학년. 3, 4학년은 고학년
select
	grade,
	CASE grade
		WHEN 1 THEN '저학년'
		WHEN 2 THEN '저학년'
		WHEN 3 THEN '고학년'
		WHEN 4 THEN '고학년'
	END,
	CASE
		WHEN grade IN (1,2) THEN '저학년'
		WHEN grade BETWEEN 3 AND 4 THEN '고학년'
		ELSE '몇학년?'
	END "컬럼별칭",
	grade 학년,
	grade AS "학년"
from student;

select
	sal,
	comm,
	CASE
		WHEN comm IS NULL THEN sal*12
		WHEN comm IS NOT NULL THEN sal*12 + comm
	END 연봉,
	CASE comm
		WHEN null THEN sal*12
		ELSE (sal*12 + comm)
	END 연봉 -- 재대로 계산이 안되는 케이스. comm = null이 재대로 성립 안됨
from emp;

select
	sal,
	CASE
		WHEN sal > 2000 THEN (CASE WHEN sal > 4000 THEN '엄청 많이 받네' ELSE '2천보다 많이 받네' END)
		ELSE '2000보다 적게 받네' END
from emp;