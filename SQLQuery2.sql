

--Select* 
--From PortfolioProject..CovidVacinations
--order by 3,4

--Select Data that wer are going to be using


--Looking at total cases vs total deaths
--What percentage of population got covid
--Select Location,date, total_cases, total_deaths,Population, (total_cases/population)*100 as covidpercentage
--From PortfolioProject..CovidDeaths
--Where location like '%spain%'
--order by 1,2

--Looking at countries with bigest infection rate by population
Select Location,Population, Max(total_cases) as highestinfectionCount, Max((total_cases/population))*100 as DeathPercenage
From PortfolioProject..CovidDeaths
Group by Location,Population
order by DeathPercenage desc

--Showing countries with highest death counts
Select Location, Max(total_deaths) as totaldeath
From PortfolioProject..CovidDeaths
--Where location like '%spain%'
Where Continent is not null
Group by Location
order by totaldeath desc

--Death count by continent
--Showing countries with highest death counts
Select Location, Max(total_deaths) as totaldeath
From PortfolioProject..CovidDeaths
--Where location like '%spain%'
Where Continent is  null
Group by Location
order by totaldeath desc

--GLobal Numbers
--Select date, SUM(new_cases) as totalcases, SUM(new_deaths)as totaldeaths, SUM(New_deaths)/SUM(new_cases)*100 as Deathpercent
--From PortfolioProject..CovidDeaths
--where continent is not null
--Group by date
--order by 1,2



--Use CTE
;With PopvsVac (Continent,Location,Date,Population,New_Vaccinations, Rolingpeoplevac)
as
(
Select dea.continent, dea.location, dea.date,dea.population, vac.new_vaccinations
, SUM(vac.new_vaccinations) OVER (Partition by dea.Location Order by dea.location, dea.date) as Rolingpeoplevac
From PortfolioProject..CovidDeaths dea
join PortfolioProject..CovidVacinations vac
	On dea.location=vac.location
	and dea.date=vac.date
where dea.continent is not null
)
Select*, (Rolingpeoplevac/Population)*100
From PopvsVac

--Temp Table
Drop Table if exists #PercenrPopulationVaccinated
Create Table #PercenrPopulationVaccinated
(
Continent nvarchar(255),
Location nvarchar(255),
Date datetime,
Population numeric,
New_caccinations numeric,
Rolingpeoplevac numeric
)


Insert into #PercenrPopulationVaccinated
Select dea.continent, dea.location, dea.date,dea.population, vac.new_vaccinations
, SUM(vac.new_vaccinations) OVER (Partition by dea.Location Order by dea.location, dea.date) as Rolingpeoplevac
From PortfolioProject..CovidDeaths dea
join PortfolioProject..CovidVacinations vac
	On dea.location=vac.location
	and dea.date=vac.date
where dea.continent is not null

Select*, (Rolingpeoplevac/Population)*100
From  #PercenrPopulationVaccinated


--Creating view for store data for later visualization
Create view PercenrPopulationVaccinated as
Select dea.continent, dea.location, dea.date,dea.population, vac.new_vaccinations
, SUM(vac.new_vaccinations) OVER (Partition by dea.Location Order by dea.location, dea.date) as Rolingpeoplevac
From PortfolioProject..CovidDeaths dea
join PortfolioProject..CovidVacinations vac
	On dea.location=vac.location
	and dea.date=vac.date
where dea.continent is not null
--order by 2,3