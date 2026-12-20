select commitment_key from {{ ref('fact_capital_call') }} c join {{ ref('fact_investor_commitment') }} i using(commitment_key)
group by commitment_key having sum(c.amount)>max(i.amount)
union all
select call_line_key from {{ ref('fact_investor_contribution') }} p join {{ ref('fact_capital_call') }} c using(call_line_key)
group by call_line_key having sum(p.amount)>max(c.amount)
