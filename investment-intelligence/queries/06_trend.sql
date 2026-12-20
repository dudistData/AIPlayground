-- Review portfolio trends and month-over-month changes.
select period,noi,noi-lag(noi) over(order by period) as change_amount from mart.mart_portfolio_overview order by period;
