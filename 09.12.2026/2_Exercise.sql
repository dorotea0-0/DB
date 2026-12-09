use client_db;

-- 2а
select date, sum(hits), sum(loads)
from stats
group by date;

-- 2б
select country, sum(hits), sum(loads)
from stats
group by country;

-- 2в
select date, country, sum(hits) as hits, sum(loads) as loads
from stats
group by date, country;

-- 3а
select date, avg(hits) from stats group by date;

-- 3б
select country, avg(hits) from stats group by country;

-- 4а
select date, avg(loads) as avg_l
from stats
group by date;

-- 4б
select country, avg(loads) as avg_l
from stats
group by country;

-- 5а
select date, max(loads), min(loads)
from stats
group by date;

-- 5б
select country, max(loads), min(loads)
from stats
group by country;

-- 6
select date, round(sum(hits) / sum(loads), 4) as conv
from stats
group by date;

-- 7
select date, sum(hits) / sum(loads) as conv
from stats
group by date
order by conv desc
limit 1;

-- 8
select country, sum(hits) / sum(loads) as conv
from stats
group by country
order by conv desc
limit 5;