use portfolio
select * from portfolio..CovidDeaths;
select * from portfolio..CovidVaccinations;

select Location, population,max(total_cases) as maximum_case,max((total_cases/population)*100) as Max_DeathPresentage
from portfolio..CovidDeaths
group by portfolio..CovidDeaths.location,population
order by 1,2;


--showing the highest death count per Population
select location, max(cast(total_deaths as int))as max_death
from portfolio..CovidDeaths
where continent is not null
group by portfolio..CovidDeaths.location
order by Max_death desc;

--break things down by continent


select location, max(cast(total_deaths as int))as max_death
from portfolio..CovidDeaths
where continent is null
group by portfolio..CovidDeaths.location
order by Max_death desc;

--showing the continent with highest death count per population 
select continent, max(cast(total_deaths as int))as max_death
from portfolio..CovidDeaths
where continent is not null
group by portfolio..CovidDeaths.continent
order by Max_death desc;

--Global numbers 
select date, sum(new_cases) as total_cases ,sum(new_deaths) as total_deaths ,(sum(new_deaths)/sum(new_cases))*100 as Death_presentage
from portfolio..CovidDeaths
where continent is not null
group by date
order by 1,2;

---looking at total poopulation vs vaccination
select deat.continent,deat.location,deat.date,population,
sum(cast(vac.new_Vaccinations as int)) over (partition by deat.location)
from  portfolio..CovidDeaths deat
join portfolio..CovidVaccinations vac 
on  deat.location=vac.location;

select location, sum(cast(new_deaths as int)) as totaldeathcount
from portfolio..CovidDeaths
where continent is  null
and location not in ('world','Europian union','International')
group by location 
order by totaldeathcount desc;








