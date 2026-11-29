create database banking_data;

select top 5 * from customer;
select * from gender;
select top 5 * from banking_realtionships;
select top 5 * from investment_advisiors;

-- 1. Basic Filtering & Sorting

-- High-Income Clients: Which clients have an Estimated Income greater than $250,000, sorted from highest to lowest income?
select client_id, estimated_income
from customer
where estimated_income>=250000
order by estimated_income desc;

-- Loyalty Tier Lookup: How many clients belong to the 'Gold' Loyalty Classification?
select count(loyalty_classification) as Loyalty_lookup
from customer
where loyalty_classification = 'Gold';

-- Multiple Properties: List the Name, Occupation, and Properties Owned for clients who own 3 or more properties.
select name,occupation,properties_owned
from customer
where properties_owned>=3;

-- Specific Nationality & Fee: Find all 'European' clients who are on a 'High' Fee Structure.
select client_id, nationality, fee_structure
from customer
where nationality = 'European' and fee_structure = 'High';


-- 2. Aggregations & Grouping

-- Clients by Nationality: How many clients are there for each Nationality?
select nationality,count(client_id) as 'No of Clients'
from customer
group by nationality;

-- Average Balance by Loyalty: What is the average Saving Accounts balance and average Checking Accounts balance for each Loyalty 
-- Classification?
select loyalty_classification, AVG(saving_accounts) as 'Average_Saving_Accounts_Balance', AVG(checking_accounts) as 'Average_Checking_Accounts_Balance'
from customer
group by loyalty_classification;

-- Total Loans by Risk: What is the total sum of Bank Loans grouped by Risk Weighting?
select risk_weighting, SUM(bank_loans)
from customer
group by risk_weighting;

-- Banking Contact Workload: Which Banking Contact manages the most clients?
select banking_contact, COUNT(client_id) as 'clients'
from customer
group by banking_contact
order by clients DESC;


-- 3. Conditional Logic & Date Filtering

-- High-Utilization Filter: Which Occupation categories have an average Credit Card Balance greater than $3,000?
select occupation, AVG(credit_card_balance) as 'avg_credit_card_balance'
from customer
group by occupation
having AVG(credit_card_balance) > 3000;

-- Age Bracket Segmentation: Group clients into age brackets (e.g., Under 30, 30–50, Over 50) using a CASE statement and 
-- count how many clients fall into each group.
select 
	case
		when age < 30 then 'Under 30'
		when age < 30 and age > 50 then '30 - 50'
		when age > 50 then 'Over 50'
		else 'Unknown'
	end as age_category,
	count(*) as 'no_of_clients'
from customer
group by
	case
		when age < 30 then 'Under 30'
		when age < 30 and age > 50 then '30 - 50'
		when age > 50 then 'Over 50'
		else 'Unknown'
end;





