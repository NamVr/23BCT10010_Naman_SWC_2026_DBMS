select p.sub_id as post_id,count(distinct c.sub_id) as number_of_comments
from (
select distinct sub_id
from submissions where parent_id is null
) as p
left join(
select distinct sub_id,parent_id
from submissions
where parent_id is not null
) as c
on p.sub_id=c.parent_id
group by p.sub_id
order by p.sub_id;