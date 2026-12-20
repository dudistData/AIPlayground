-- Prioritize the largest latest-month dollar shortfalls.
select property_id,property_name,period,noi_variance from mart.mart_property_performance
where period=(select max(period) from mart.mart_property_performance)
order by noi_variance,property_id limit 5;
