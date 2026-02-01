/*Queries*/
--1.Qual foi a receita total gerada das rendas por shopping no 1º Semestre de 2023
select ds.shopping_name ,sum(fr.rent_due) as total_rent
from shopping_rents.fact_rents fr
left join shopping_rents.dim_shopping ds on ds.shopping_id = fr.shopping_id
left join shopping_rents.dim_date dd on dd.date_id = fr.date_id
where dd.date_num between '2023-01-01' and '2023-06-30'
group by ds.shopping_name;

--2.Qual foram os 3 shoppings com mais faturação em 2023?
select tt.shopping_name ,max(tt.total_rents) as total 
from (
		select ds.shopping_name ,round(sum(fr.total_due)::numeric,2) as total_rents
		from shopping_rents.fact_rents fr
		left join shopping_rents.dim_shopping ds on ds.shopping_id = fr.shopping_id
		left join shopping_rents.dim_date dd on dd.date_id = fr.date_id
		where dd.date_num between '2023-01-01' and '2023-12-31'
		group by ds.shopping_name
) as tt
group by tt.shopping_name 
order by total desc
limit 3;

--3. % Ocupação em Janeiro 2023 por Shopping
select ds.shopping_name ,sh.total_shopping_sqm ,st.total_rented_sqm 
,concat(round(((st.total_rented_sqm/sh.total_shopping_sqm)*100)::numeric,2),'%') as percentage
from shopping_rents.dim_shopping ds 
left join (select fr.shopping_id ,sum(fr.rented_sqm) as total_shopping_sqm 
			from shopping_rents.fact_rents fr
			where fr.date_id = 366
			group by fr.shopping_id) sh on sh.shopping_id = ds.shopping_id 
left join (select fr.shopping_id ,sum(fr.rented_sqm) as total_rented_sqm 
			from shopping_rents.fact_rents fr
			where fr.date_id = 366
			and fr.contract_id is not null
			group by fr.shopping_id) st on st.shopping_id = ds.shopping_id 
;