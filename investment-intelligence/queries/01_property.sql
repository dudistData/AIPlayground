-- Track each property's monthly operating income.
select property_id,property_name,period,noi from mart.mart_property_performance order by property_id,period;
