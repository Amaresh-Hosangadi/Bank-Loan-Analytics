create database Bank_loan_project;
use Bank_loan_project;

-- 1.Year wise loan amount status
Select Year(issue_d) as Year_of_issue_d, concat("$",format(round(sum(loan_amnt)/1000000,0),0),"M") 
as Toal_loan_amnt from finance_1 
group by Year_of_issue_d order by Year_of_issue_d;

-- 2.Grade and sub grade wise revol_bal

select grade,sub_grade,CONCAT('$', FORMAT(ROUND(sum(revol_bal)/ 1000000, 0), 0), 'M') as total_revol_bal from finance_1 inner join finance_2 
on (finance_1.id=finance_2.id) group by grade,sub_grade order by grade,sub_grade;

-- 3.Total Payment for Verified Status Vs Total Payment for Non Verified Status

select verification_status,concat("$",format(round(sum(total_pymnt)/1000000,0),0),"M") as total_amnt_pymnt from finance_1 
inner join finance_2 on (finance_1.id=finance_2.id) 
WHERE verification_status IN ('Verified', 'Not Verified') 
group by verification_status order by verification_status;
-- 4 State wise and last_credit_pull_d wise loan status 
select Year(last_credit_pull_d) as Years,addr_state,loan_status,
COUNT(loan_status) AS Total_Loan from finance_1 
inner join finance_2 on (finance_1.id=finance_2.id)
group by addr_state,Years,loan_status order by addr_state,Years,loan_status;


-- 5.Home ownership Vs last payment date stats
select home_ownership,Year(last_pymnt_d) as Last_pymt_Years,concat("$",Format(sum(last_pymnt_amnt)/1000000,0),"M") as total 
from finance_1 inner join finance_2 
on (finance_1.id=finance_2.id) group by home_ownership,Last_pymt_Years order by Last_pymt_Years;


