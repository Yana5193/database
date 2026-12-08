--1а.общее количество записей (клиентов)
select count(id) from clients;
--получили 384

--1б.колво клиентов старше 1990 года
select count(*)
from clients
where year(dbirth)<1990;
--получили 338

--1в.количество клиентов с именем Thomas, Barbara, Willie
select count(*)
from clients
where name in('Thomas','Barbara', 'Willie')
group by name;
--получили 2 Thomas,5 Barbara,  1 Willie

--2а.сколько клиентов по каждому году рождения
select year(dbirth) as birth_year, count(*) as c_count
from clients
group by year(dbirth)
order by birth_year;
--1930г-6 чел, 1931г-1чел,1932г-6 чел,1933г-4чел,1934г-5чел,1935г-9чел,1936г-6чел, 
--1937г-7 чел, 1938г-3 чел, 1939г-5 чел, 1940г-4 чел, 1941г-7 чел, 1942г-5 чел, 1943г-5 чел, 
--1944г-3 чел, 1945г-5 чел, 1947г-6 чел, 1948г-4 чел, 1949г-7 чел, 1950г-3 чел, 1951г-8 чел, 
--1952г-5 чел, 1953г-4 чел, 1954г-5 чел, 1955г-10 чел

--2б.по году рождения среди мужчин и женщин
select year(dbirth) as birth_year, gender, count(*) as c_count
from clients
group by year(dbirth), gender
order by birth_year, gender;
-- 1930г: M-5 чел, F-1 чел; 1931г: M-1 чел; 1932г: M-3 чел, F-3 чел; 1933г: M-2 чел, F-2 чел; 
--1934г: M-3 чел, F-2 чел; 1935г: M-3 чел, F-6 чел; 1936г: M-4 чел, F-2 чел; 1937г: M-4 чел, F-3 чел; 1938г: M-2 чел, F-1 чел; 1939г: F-5 чел; 
--1940г: M-3 чел, F-1 чел; 1941г: M-3 чел, F-4 чел; 1942г: M-3 чел, F-2 чел; 1943г: M-4 чел

-- 3.количество клиентов рожденных по разным месяцам (например, в январе - 15, в феврале - 4, и т.д.)
select month(dbirth) as birth_month, count(*) as c_count
from clients
group by month(dbirth)
order by birth_month;
-- в январе-34, в феврале-29, в марте-34, в апреле-36, в мае-39, в июне-27, 
--в июле-39, в августе-36, в сентябре-27, в октябре-26, в ноябре-31, в декабре-26

--4.Определите: а) средний возраст по всем клиентам, б) минимальный возраст, в) максимальный возраст;
select
    avg(timestampdiff(year, dbirth, curdate())) as avg_age,
    min(timestampdiff(year, dbirth, curdate())) as min_age,
    max(timestampdiff(year, dbirth, curdate())) as max_age
from clients;
--средний возраст-61.0286, минимальный-27, максимальный -96

--5.Перечислите уникальные имена клиентов, рожденных в соответствующие периоды: 1960-1969, 1970-1979, 1980-1989, 1990-1999
select count(distinct name) as unique_names
from clients
where year(dbirth) between 1960 and 1969;
--55

--1970-1979
select count(distinct name) as unique_names
from clients
where year(dbirth) between 1970 and 1979;
--60

-- 1980-1989
select count(distinct name) as unique_names
from clients
where year(dbirth) between 1980 and 1989;
--52

--1990-1999
select count(distinct name) as unique_names
from clients
where year(dbirth) between 1990 and 1999;
--44

--6.Перечислите количество женщин и мужчин, рожденных в соответствующие периоды: 1940-1949, 1950-1959, 1960-1969, 1970-1979.
select gender, count(*) as c_count
from clients
where year(dbirth) between 1940 and 1949
group by gender
order by gender;
--M-28,F-18

--1950-1959
select gender, count(*) as c_count
from clients
where year(dbirth) between 1950 and 1959
group by gender
order by gender;
--M-28,F-27

--1960-1969
select gender, count(*) as c_count
from clients
where year(dbirth) between 1960 and 1969
group by gender
order by gender;
--M-40,F-25

--1970-1979.
select gender, count(*) as c_count
from clients
where year(dbirth) between 1970 and 1979
group by gender
order by gender;
--M-30,F-33
