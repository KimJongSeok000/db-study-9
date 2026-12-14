
사전준비.
CREATE TABLE temp_professor
AS
SELECT * FROM professor;

1.
temp_professor 테이블에서 직급이 조교수(assistant professor) 인 교수들의 BONUS 를 200 만원으로 인상하세요.

2.
temp_professor 테이블에서 'Sharon Stone' 교수의 직급과 동일한 직급을 가진 교수들 중 현재 급여가 250 만원이 안 되는 교수들의 급여를 15% 인상하세요.

select * from temp_professor;

update temp_professor
set bonus = 200
-- select * from temp_professor
where position = 'assistant professor';

-- 강의내용
update temp_professor
set bonus = 200
-- select * from temp_professor
where position = 'assistant professor';

-- 원래 보너스에서 200만원 인상
set bonus = bonus + 200  -- null + 200 = null
coalesce(bonus, 0) + 200 -- null이면 0으로 간주


update temp_professor
set pay = pay * 1.15
-- select * from temp_professor
where position = (select position from temp_professor where name = 'Sharon Stone')
and pay < 250;

-- 강의내용
select 
	pay,
	pay * 1.15
	pay + pay * 0.15
from temp_professor
where position = (select position from temp_professor
					where name = 'Sharon Stone')
and pay < 250;

update temp_professor
set pay = pay * 1.15
-- select * from temp_professor
where position = (select position from temp_professor
					where name = 'Sharon Stone')
and pay < 250;

select * from temp_professor
where position = (select position from temp_professor
					where name = 'Sharon Stone');