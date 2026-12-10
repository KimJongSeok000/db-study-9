/*
참조 테이블 : panmae, product, gift
출력 데이터 : 상품명, 상품가, 구매수량, 총금액,
적립포인트, 새해2배적립포인트, 사은품명, 포인트 범위

- panmae 테이블을 기준으로 포인트를 보여준다.
- 포인트는 구매한 금액 1원당 100의 포인트를 부여한다.
(단, 01월 01인 경우는 새해 이벤트로 인해 1원당 200의 포인트를 부여한다.)
- 적립포인트와 새해2배적립포인트를 모두 보여준다.
(이 경우, 이벤트 날인 01월 01일을 제외하고는 포인트가 동일 할 것이다.)
- 새해2배적립포인트를 기준으로 해당 포인트 기준으로 받을수 있는 사은품을 보여준다.
- 사은품 명 옆에 해당 사은품을 받을 수 있는 포인트의 범위를 함께 보여준다.

* 출력 양식과 컬럼 헤더에 표기되는 이름 확인!
*/

select * from panmae;
select * from product;
select * from gift;

select
	-- TO_DATE(pm.p_date, 'yyyymmdd'), -- date 타입
	TO_CHAR(pm.p_date::date, 'yyyy-mm-dd') 판매일자, -- txt 타입
	pm.p_code 상품코드,
	pd.p_name 상품명,
	TO_CHAR(pd.p_price, 'fm999,999,999') 상품가격,
	pm.p_qty 구매수량,
	TO_CHAR(pm.p_total, 'fm999,999,999') 총금액,
	pm.p_total * 100 적립포인트,
	case
		when RIGHT(pm.p_date, 4) = '0101' then pm.p_total * 200
		else pm.p_total * 100
	end "적립 2배 이벤트",
	gf.gname 사은품명 ,
	gf.g_start 포인트START,
	gf.g_end 포인트END
from panmae pm, product pd, gift gf
where pm.p_code = pd.p_code
and (case
		when RIGHT(pm.p_date, 4) = '0101' then pm.p_total * 200
		else pm.p_total * 100
	end ) between gf.g_start and gf.g_end
order by pm.p_date;




