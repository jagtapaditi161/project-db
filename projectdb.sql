use project_db;
SELECT
  *
FROM
 PM_DATA
LIMIT
  10;
#Retrieve all project names and their statuses.
select projectname,status from pm_data;

#List all projects in the IT department.
select projectname from pm_data where department= 'IT'

#Show projects with ProjectCost greater than 1,00,000.
SELECT projectname from pm_data where projectcost > 100000;

  
SELECT REPLACE(projectcost, ',', '')::NUMBER(12,2)
from pm_data;

SELECT REPLACE(projectbenefit, ',', '')::NUMBER(12,2)
from pm_data;

ALTER TABLE PM_DATA ADD COLUMN PROJECTCOST_NUM NUMBER(12,2);
ALTER TABLE PM_DATA ADD COLUMN PROJECTBENEFIT_NUM NUMBER(12,2);

UPDATE PM_DATA SET
    PROJECTCOST = REPLACE(PROJECTCOST, ',', '')::NUMBER(12,2),
    PROJECTBENEFIT = REPLACE(PROJECTBENEFIT, ',', '')::NUMBER(12,2);

SELECT projectname from pm_data where projectcost > 100000;

#Get all projects that are Completed.
select projectname from pm_data where status= 'Completed';

#Display project names and completion percentage sorted by highest completion
select projectname , completion from pm_data order by completion desc;

##Find the total number of projects.
select count(*) as total_projects from pm_data;

Get the average project cost.
select round(avg(projectcost)) from pm_data;

ALTER TABLE pm_data 
MODIFY COLUMN projectbenefit NUMBER(12,2);

Find the maximum and minimum project benefit.
select max(projectbenefit) and min(projectbenefit) from pm_data;

Count how many projects are in each Status.
select COUNT(*) as project_count, STATUS from pm_data group by status;

Find the total ProjectCost per Department.
SELECT department, sum(projectcost) as total_projectcost from pm_data group by department;

##Find departments where total project cost is greater than 5,00,000.
 select department, sum(projectcost) as total_cost from pm_data group by department having total_cost >500000; 

#Count number of projects handled by each ProjectManager.
select projectmanager, count(*) as numof_project from pm_data group by projectmanager;

#Show regions having more than 3 projects.
 select region, count(*) as project_count from pm_data group by region having project_count > 3;

#Find departments with average completion > 70.
select department from pm_data group by department having  avg(completion) > 50;

#Find project managers handling high complexity projects.
select projectmanager from pm_data where complexity = 'High' group by projectmanager;

#List projects where benefit > cost (profitable projects).

select projectname , projectbenefit, projectcost from pm_data where projectbenefit > projectcost;

#Find the top 3 most expensive projects.
select projectname, projectcost from pm_data order by projectcost desc limit 3;

#Rank projects based on completion percentage
select projectname, completion, rank()over(order by completion desc) as rank from pm_data;

#Find the second highest project cost
select  max(projectcost) from pm_data where projectcost < (select  max(projectcost) from pm_data);

#Find projects where completion is below department average
 select * from pm_data p where p.completion < ( select avg(completion)from pm_data where department=p.department )

