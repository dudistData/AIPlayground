-- Follow up on calls that have not been fully paid.
select fund_name,sum(called) as called,sum(contributed) as contributed,sum(called-contributed) as outstanding
from mart.mart_investor_commitments group by fund_key,fund_name order by fund_name;
