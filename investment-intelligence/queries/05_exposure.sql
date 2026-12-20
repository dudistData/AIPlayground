-- Identify participants in funds holding below-budget assets. Exposure is indirect.
select i.investor_key,i.legal_name,p.fund_name,p.property_id,p.property_name,p.noi_variance
from mart.mart_investor_commitments i join mart.mart_property_performance p using(fund_key)
where i.committed>0 and p.noi_variance<0 and p.period=(select max(period) from mart.mart_property_performance)
order by p.noi_variance,i.investor_key,p.property_id;
