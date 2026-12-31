select distinct amount
  from (
    select amount,
      dense_rank() 
          over(order by amount desc) as tier
      from cloud_costs
    ) as ranked
    where tier <= 3
order by amount desc;
