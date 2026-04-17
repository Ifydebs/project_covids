use project;

create table covids
(
continent varchar(255),
location varchar(255),
date date,
total_cases int,
new_cases int,
total_deaths int,
new_deaths int,
total_cases_per_million decimal(10,3),
new_cases_per_million decimal(10,3),
total_deaths_per_million decimal(10,3),
new_deaths_per_million decimal(10,3),
stringency_index decimal(10,2),
population_density decimal(10,3),
median_age decimal(10,1),
aged_65_older decimal(10,3),
aged_70_older decimal(10,3),
gdp_per_capita decimal(10,3),
diabetes_prevalence decimal(10,2),
female_smokers decimal(10,1),
male_smokers decimal(10,1),
handwashing_facilities decimal(10,3),
life_expectancy decimal(10,2),
human_development_index decimal(10,3) 
);
      

select * from project.covids;

load data infile 'covids.csv'
into table covids
fields terminated by ','
ignore 1 lines;


select * from project.covids;

/* how do total covid-19 cases, deaths                   
vary across continents overtime(2020)
africa-nigeria
asia-china
north america-u s a 
south america-brazil
europe-uk
australia, january-june 2020 */

select
continent,
location,
date,
total_cases,
total_deaths
from project.covids
where continent = 'Africa'
and location = 'nigeria'
and date between '2020-01-01' and '2020-06-30'
order by date;


 select 
 continent,
 location, 
 max(total_cases) as totalcases ,
 max(total_deaths) as totaldeaths
 from project.covids
 where continent in ('africa', 'asia', 'north america',
 'south america', 'europe', 'oceania') and
location in ('nigeria','china', 'united states', 
'brazil', 'united kingdom', 'australia')
and  year(date) = 2020 
group by  continent, location
order by continent, location;

   /* OR */

select
a.continent as australia_continent,
a.location as australia_location,
a.date,
a.total_cases as australia_cases,
a.total_deaths as australia_deaths,

b.continent as brazil_continent,
b.location as brazil_location,
b.total_cases as brazil_cases,
b.total_deaths as brazil_deaths,


c.continent as china_continent,
c.location as china_location,
c.total_cases as china_cases,
c.total_deaths as china_deaths,

n.continent as nigeria_continent,
n.location as nigeria_location,
n.total_cases as nigeria_cases,
n.total_deaths as nigeria_deaths,

u.continent as uk_continent,
u.location as uk_location,
u.total_cases as uk_cases,
u.total_deaths as uk_deaths,

us.continent as usa_continent,
us.location as usa_location,
us.total_cases as usa_cases,
us.total_deaths as usa_deaths


from project.australia a
inner join project.brazil b on a.date = b.date
inner join project.china c on a.date = c.date
inner join project.nigeria n on a.date = n.date
inner join project.uk u on a.date = u.date
inner join project.usa us on a.date = us.date


where year(a.date) = 2020;

/* countries with the highest total cases
   and total deaths per million.*/ 
   
   select
   location,
   sum(total_cases_per_million)
   as Totalcasessum,
   sum(total_deaths_per_million)
   as totaldeathssum
   from project.covids
   group by location
   order by totalcasessum desc; 
   
   
   select
   location,
   sum(total_cases_per_million)
   as Totalcasessum,
   sum(total_deaths_per_million)
   as totaldeathssum
   from project.covids
   group by location
   order by totaldeathssum desc; 
   
   /* continents with the fastest 
     growth in new cases per million*/
     
     select
     continent,
     sum(new_cases_per_million)
     as total_new_cases_per_million
     from project.covids
     where continent is not null
     group by continent
     order by total_new_cases_per_million
     desc;
     
     /* How does the stringency index distribution
     vary across countries and time (2021,2022)*/
     
     select 
     location, 
     sum(case when year(date) = 2021 then
     stringency_index else 0 end)
     as stringency_2021,
     sum(case when year(date) = 2022 then
     stringency_index else 0 end)
     as stringency_2022
     from project.covids
     where year(date) in (2021,2022)
     group by location;
     
     /* what are the monthly trends in 
     new cases and new deaths globally?*/
     
     
     /* monthly trends in new cases globally  jan-dec 2021*/
     
    select 
    location,
    sum(case when month(date) = 1 then
    new_cases else 0 end) as Jan,
    sum(case when month(date) = 2 then
    new_cases else 0 end) as Feb,
    sum(case when month(date) = 3 then
    new_cases else 0 end) as Mar,
    sum(case when month(date) = 4 then
    new_cases else 0 end) as Apr,
    sum(case when month(date) = 5 then
    new_cases else 0 end) as May,
    sum(case when month(date) = 6 then
    new_cases else 0 end) as Jun,
    sum(case when month(date) = 7 then
    new_cases else 0 end) as Jul,
    sum(case when month(date) = 8 then
    new_cases else 0 end) as Aug,
    sum(case when month(date) = 9 then
    new_cases else 0 end) as Sep,
    sum(case when month(date) = 10 then
    new_cases else 0 end) as Oct,
    sum(case when month(date) = 11 then
    new_cases else 0 end) as Nov,
    sum(case when month(date) = 12 then
    new_cases else 0 end) as 'Dec'
    from project.covids
    where year(date) = 2021
    group by location
    order by location;
    
    /* monthly trends in new deaths globally jan-dec 2022*/
    
    select 
    location,
    sum(case when month(date) = 1 then
    new_deaths else 0 end) as Jan,
    sum(case when month(date) = 2 then
    new_deaths else 0 end) as Feb,
    sum(case when month(date) = 3 then
    new_deaths else 0 end) as Mar,
    sum(case when month(date) = 4 then
    new_deaths else 0 end) as Apr,
    sum(case when month(date) = 5 then
    new_deaths else 0 end) as May,
    sum(case when month(date) = 6 then
    new_deaths else 0 end) as Jun,
    sum(case when month(date) = 7 then
    new_deaths else 0 end) as Jul,
    sum(case when month(date) = 8 then
    new_deaths else 0 end) as Aug,
    sum(case when month(date) = 9 then
    new_deaths else 0 end) as Sep,
    sum(case when month(date) = 10 then
    new_deaths else 0 end) as Oct,
    sum(case when month(date) = 11 then
    new_deaths else 0 end) as Nov,
    sum(case when month(date) = 12 then
    new_deaths else 0 end) as 'Dec'
    from project.covids
    where year(date) = 2022
    group by location
    order by location;
    
    /* how do developed vs developing countries
    (based on human development index) 
    compare in total cases and deaths?*/
    
    select
    location,
    human_development_index,
    total_cases, total_deaths
    from project.covids
    where date = '2020-03-31';
    
    /*what differences exist between countries
    with high vs low population density 
    in terms of infection rates?*/
    
    select 
    location, new_cases,
    population_density
    from project.covids
    where date = '2020-03-31'
    order by population_density
    desc;
    
    select 
    location, new_cases,
    population_density
    from project.covids
    where date = '2020-03-31'
    order by population_density
    asc;
     
	select 
    location, new_cases,
    new_deaths,
    population_density
    from project.covids
    where location in ('Monaco', 'Singapore', 'Gibraltar', 'Bahrain', 
    'Maldives', 'Anguilla', 'Cook islands', 'England', 'French Guiana')
    and date = '2020-03-31';
    
    /*how do countries with higher median age
    compare to younger populations in covid-19 mortality?*/
    
    select 
    location, median_age,
    total_deaths
    from project.covids
    where date = '2022-03-31'
    order by median_age
    desc;
    
    select 
    location, median_age,
    total_deaths
    from project.covids
    where date = '2022-03-31'
    order by median_age
    asc;
    
    select 
    location, median_age,
    total_deaths, new_deaths
    from project.covids
    where location in ('Japan', 'Italy', 'Germany', 'Portugal', 
     'Martinique', 'American samao', 'Andorra', 'Anguilla', 
    'Bermuda', 'Cayman Islands')
    and date = '2022-03-31';
    
    /*what is the difference in outcomes between
    countries with high vs low GDP per capita?*/
    
    select 
    location, gdp_per_capita,
    total_deaths
    from project.covids
    where date = '2022-03-31'
    order by gdp_per_capita
    asc;
    
    select 
    location, gdp_per_capita,
    total_deaths
    from project.covids
    where date = '2022-03-31'
    order by gdp_per_capita
    desc;
    
    select 
    location, gdp_per_capita,
    total_deaths
    from project.covids
    where location in ('American samao', 'Andorra', 'Anguilla', 'Cook islands', 
     'cuba', 'Qatar', 'Macao', 'Luxembourg', 
    'Singapore', 'Brunei')
    and date = '2022-03-31';
    
    /*How do continents compare in terms of 
    cases per million vs deaths?*/
    
 select 
 continent,
 location, 
 total_cases_per_million,
 total_deaths_per_million
 from project.covids
 where continent in ('africa', 'asia', 'north america',
 'south america', 'europe', 'oceania') and
location in ('nigeria','china', 'united states', 
'brazil', 'united kingdom', 'australia')
and date = '2020-12-31' 
order by continent, location;

/*what is the relationship between stingency index
and new cases per million?*/

select location, stringency_index,
new_cases_per_million
from project.covids
where date = '2022-01-01';

/* Is there a correlation between aged 65+ 
population and total deaths per million?*/

select 
location, aged_65_older,
total_deaths_per_million
from project.covids
where date = '2022-01-01';

/*How does diabetes prevalence relate to 
covid death rates?*/

select 
location, diabetes_prevalence,
total_deaths_per_million, total_deaths
from project.covids
where date = '2022-01-01';

/* What is the relationship between smoking rates
(male/female) and covid outcomes?*/

select 
location, female_smokers, Male_smokers,
total_deaths_per_million, total_deaths
from project.covids
where date = '2022-01-01';

/*does population density significantly influence
the spread of covid?*/

select 
location, population_density,
new_cases, new_deaths
from project.covids
where date = '2021-12-31';






     
     
     
     
     
     
     
     
     
     