--Сделайте подсчет суммы хитов и загрузок: а) по каждому дню, б) по каждой стране, в) по каждому дню по каждой стране;
select `date`, sum(`hits`) as `total_hits`, sum(`loads`) as `total_loads`
from `stats`
group by `date`
order by `date`;

--б) по каждой стране,
select `country`, sum(`hits`) as `total_hits`, sum(`loads`) as `total_loads`
from `stats`
group by `country`
order by `total_hits` desc;

-- в) по каждому дню по каждой стране
select `date`, `country`, sum(`hits`) as `total_hits`, sum(`loads`) as `total_loads`
from `stats`
group by `date`, `country`
order by `date`, `country`;

--Вычислите среднее значение хитов: а) по дням, б) по странам
select `date`, avg(`hits`) as `avg_hits`
from `stats`
group by `date`
order by `date`;

--б) по странам
select `country`, avg(`hits`) as `avg_hits`
from `stats`
group by `country`
order by `avg_hits` desc;

--Вычислите среднее значение загрузок: а) по дням, б) по странам;
select `date`, avg(`loads`) as `avg_loads`
from `stats`
group by `date`
order by `date`;
--б) по странам;
select `country`, avg(`loads`) as `avg_loads`
from `stats`
group by `country`
order by `avg_loads` desc;

--Определите максимальное и минимальное значение загрузок: а) по дням, б) по странам
select `date`, max(`loads`) as `max_loads`, min(`loads`) as `min_loads`
from `stats`
group by `date`
order by `date`;

--б) по странам;
select `country`, max(`loads`) as `max_loads`, min(`loads`) as `min_loads`
from `stats`
group by `country`
order by `max_loads` desc;

--Вычислите по каждому дню конверсию (отношение хитов к загрузкам)
select
    `date`,
    sum(`hits`) as `total_hits`,
    sum(`loads`) as `total_loads`,
    sum(`hits`) / nullif(sum(`loads`), 0) as `conversion`
from `stats`
group by `date`
order by `date`;

--Найдите день с максимальной конверсией;
select
    `date`,
    sum(`hits`) as `total_hits`,
    sum(`loads`) as `total_loads`,
    sum(`hits`) / nullif(sum(`loads`), 0) as `conversion`
from `stats`
group by `date`
having sum(`loads`) > 0
order by `conversion` desc
limit 1;
--Найдите топ-5 стран с максимальной конверсией
select
    `country`,
    sum(`hits`) as `total_hits`,
    sum(`loads`) as `total_loads`,
    sum(`hits`) / nullif(sum(`loads`), 0) as `conversion`
from `stats`
group by `country`
having sum(`loads`) > 0
order by `conversion` desc
limit 5;