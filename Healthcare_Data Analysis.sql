create database Healthcare;

use Healthcare;

select count(*) from healthcare_dataset;

select * from healthcare_dataset;

-- Retrieve all patient details who were admitted in 2024.

select * from healthcare_dataset
where `Date of Admission` = 2024;

-- Display unique medical conditions treated in the hospital.

select distinct `Medical Condition`
from healthcare_dataset;

-- Find patients whose test results are “Abnormal”.

select * from healthcare_dataset
where `Test Results` = "Abnormal";

-- Count the total number of male and female patients.

select Gender,count(*) from healthcare_dataset
group by Gender;

-- List the top 10 patients with the highest billing amount.

select * from healthcare_dataset
order by `Billing Amount` Desc
limit 10;

-- Find all patients older than 60 with “Diabetes”.

select * from healthcare_dataset
where `Medical Condition` = 'Diabetes'
and Age > 60;

-- Display patients whose admission type is “Emergency”.

select * from healthcare_dataset
where `Admission Type` = "Emergency";

-- Retrieve all patients whose billing amount is between 10,000 and 50,000.

select * from healthcare_dataset
where `Billing Amount` between  10000 and 50000;

-- Show patients sorted by discharge date.

select * from healthcare_dataset
order by `Discharge Date`
desc;

-- Find average billing amount per medical condition.

select `Medical Condition`,avg(`Billing Amount`) as Avg_treatment_cost
from healthcare_dataset
group by `Medical Condition`;

-- Count number of patients admitted per hospital.

select Hospital,count(*) from healthcare_dataset
group by Hospital;

-- Calculate total revenue generated per insurance provider.

select`Insurance Provider`, sum(`Billing Amount`) as Revenue  from healthcare_dataset
group by `Insurance Provider`;

-- Find the hospital with the highest total billing.

select Hospital,`Billing Amount` as High_Total_Billing
from healthcare_dataset
order by `Billing Amount` desc limit 1;

-- Display average patient age per doctor.

select Doctor, avg(Age) as Avg_Age_Pt from healthcare_dataset
group by Doctor;

-- Find patients whose billing amount is greater than the average billing.

select *  from healthcare_dataset
where `Billing Amount` > (select avg(`Billing Amount`) as Avg_Cost from 
healthcare_dataset);

select avg(`Billing Amount`) as Avg_Cost from 
healthcare_dataset;

-- Retrieve doctors who handled patients with the highest billing.

select Doctor from healthcare_dataset
where `Billing Amount`= (select max(`Billing Amount`) from healthcare_dataset);

select Doctor,`Billing Amount`,`Medical Condition`from healthcare_dataset
order by `Billing Amount` desc limit 1;

-- List all patients having the same medical condition as the one with maximum billing.

select * from healthcare_dataset
where `Medical Condition` = (select `Medical Condition` from healthcare_dataset
where `Billing Amount` = ( select  Max(`Billing Amount`) from healthcare_dataset) 
limit 1);

-- Rank patients based on billing amount.

select *,
RANK() over (order by `Billing Amount` desc) as Ranking 
from  healthcare_dataset;

-- Calculate running total of billing amounts ordered by admission date.

select *,
sum(`Billing Amount`)over(order by DATE(`Date of Admission`) rows between unbounded preceding and current row) as Running_total
from 
healthcare_dataset
order by date(`Date of Admission`);

-- Show patients with top 3 billing per hospital.

select * from (
select Hospital,`Billing Amount`,
row_number() over (partition by Hospital order by `Billing Amount` desc) as Rn
from healthcare_dataset) as Ranked
where Rn<= 3
order by Hospital,
`Billing Amount`desc;


-- Find cumulative count of admissions over time.

select `Date of Admission`,
count(*) as daily_admissions,
sum(count(*)) over (order by  `Date of Admission`) as cumulative_admissions
from healthcare_dataset
group by `Date of Admission`
order by `Date of Admission`;



