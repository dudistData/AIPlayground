-- Compare executed fundraising by fund.
select fund_name,sum(committed) as commitments from mart.mart_investor_commitments group by fund_key,fund_name order by fund_name;
