BANK LOAN REPORT QUERY DOCUMENT 
A: BANK LOAN REPORT | SUMMARY 
KPI’s: 
Total Loan Applications: 
SELECT count(id) 'Total Applications' from bankloan; 
 
MTD Loan Applications:   
select count(id) 'MTD Total Applications' from bankloan where month(issue_date) = 12 and 
year(issue_date) = 2021; 
 
PMTD Loan Applications 
select count(id) 'PMTD Total Applications' from bankloan where month(issue_date) = 11 and 
year(issue_date) = 2021; 
 
MoM Loan Applications: 
SELECT   ((select COUNT(id)  
      from bankloan  
      where month(issue_date) = 12 AND year(issue_date) = 2021) -  
     (select COUNT(id) from bankloan  
      where month(issue_date) = 11 AND year(issue_date) = 2021)) / 
NULLIF( 
         (select COUNT(id) from bankloan  
          where month(issue_date) = 11 AND year(issue_date) = 2021), 0) * 100  
AS 'MOM Total Applications Change (%)'; 
 
Total Funded Amount: 
select concat(format(sum(loan_amount)/1000000,2), ' M') 'Total Funded Amount' from 
bankloan; 
MTD Total Funded Amount:  
select concat(format(sum(loan_amount)/1000000,2), ' M') as 'MTD Total Funded Amount' from 
bankloan where month(issue_date) = 12 and year(issue_date) = 2021; 
PMTD Total Funded Amount: 
select concat(format(sum(loan_amount)/1000000,2), ' M') as 'PMTD Total Funded Amount' from 
bankloan where month(issue_date) = 11 and year(issue_date) = 2021; 
MoM Total Funded Amount: 
SELECT  
((select sum(loan_amount) from bankloan  
where month(issue_date) = 12 AND year(issue_date) = 2021) -  
(select sum(loan_amount) from bankloan  
where month(issue_date) = 11 AND year(issue_date) = 2021)) / 
NULLIF( 
(select sum(loan_amount) from bankloan  
where month(issue_date) = 11 AND year(issue_date) = 2021), 0) * 100  
as 'MOM Total Funded Amount (%)'; 
Total Amount Received: 
select concat(format(sum(total_payment)/1000000,2),' M') 'Total Amount Received' from 
bankloan; 
MTD Total Amount Received: 
select concat(format(sum(total_payment)/1000000,2),' M') 'MTD Total Amount Received' from 
bankloan where month(issue_date) = 12 AND year(issue_date) = 2021; 
PMTD Total Amount Received: 
select concat(format(sum(total_payment)/1000000,2),' M') 'PMTD Total Amount Received' from 
bankloan where month(issue_date) = 11 AND year(issue_date) = 2021; 
MoM Total Amount Received: 
SELECT  
((select sum(total_payment) from bankloan  
where month(issue_date) = 12 AND year(issue_date) = 2021) -  
(select sum(total_payment)  
from bankloan  
where month(issue_date) = 11 AND year(issue_date) = 2021)) / 
NULLIF( 
(select sum(total_payment) from bankloan  
where month(issue_date) = 11 AND year(issue_date) = 2021), 0) * 100  
as 'MOM Total Amount Received(%)'; 
Average Interest Rate: 
select concat(format(avg(int_rate)*100,2),' %') 'Average Interest Rate' from bankloan; 
MTD Average Interest: 
select concat(format(avg(int_rate)*100,2),' %') 'MTD Average Interest Rate' from bankloan where 
month(issue_date) = 12 and year(issue_date) = 2021; 
PMTD Average Interest: 
select concat(format(avg(int_rate)*100,2),' %') 'PMTD Average Interest Rate' from bankloan 
where month(issue_date) = 11 and year(issue_date) = 2021; 
MoM Average Interest: 
SELECT  
((select avg(int_rate) from bankloan  
where month(issue_date) = 12 AND year(issue_date) = 2021) -  
(select avg(int_rate) from bankloan  
where month(issue_date) = 11 AND year(issue_date) = 2021)) / 
NULLIF( 
(select avg(int_rate) from bankloan  
where month(issue_date) = 11 AND year(issue_date) = 2021), 0) * 100  
as 'MOM Interest Rate(%)'; 
Avg DTI: 
select concat(format(avg(dti)*100,2),' %') 'Average DTI' from bankloan; 
MTD Avg DTI: 
select concat(format(avg(dti)*100,2),' %') 'MTD Average DTI' from bankloan where 
month(issue_date) = 12 and year(issue_date) = 2021; 
PMTD Avg DTI: 
select concat(format(avg(dti)*100,2),' %') 'PMTD Average DTI' from bankloan where 
month(issue_date) = 11 and year(issue_date) = 2021; 
PMTD Avg DTI: 
SELECT  
((select avg(dti) from bankloan  
where month(issue_date) = 12 AND year(issue_date) = 2021) -  
(select avg(dti) from bankloan  
where month(issue_date) = 11 AND year(issue_date) = 2021)) / 
NULLIF( 
(select avg(dti) from bankloan  
where month(issue_date) = 11 AND year(issue_date) = 2021), 0) * 100  
as 'MOM Interest Rate(%)'; 
GOOD LOAN ISSUED 
Good Loan Percentage: 
Select (format((count(case when loan_status = 'Fully Paid' or loan_status = 'Current' then id 
end) * 100) / count(id),2)) 'Good loan Percentage' from bankloan; 
Good Loan Applications: 
select concat (format(count(id)/1000,2),' K') 'Good loan Applications' from bankloan where 
loan_status in ('Fully Paid' , 'Current'); 
Good Loan Funded Amount: 
select concat (format(sum(loan_amount)/1000000,2), ' M') 'Good Loan Funded Amount' from 
bankloan where loan_status in ('Fully Paid' , 'Current'); 
Good Loan Amount Received: 
select concat(format(sum(total_payment)/1000000,2), ' M') 'Good Loan Received Amount' from 
bankloan where loan_status in ('Fully Paid' , 'Current'); 
BAD LOAN ISSUED 
Bad Loan Percentage: 
Select (format((count(case when loan_status = 'Charged off' then id end) * 100) / count(id),2))  
'Bad Loan Percentage' from bankloan; 
Bad Loan Applications: 
select concat(format(count(id)/1000,2),' K') 'Bad loan Applications' from bankloan where 
loan_status in ('Charged off'); 
Bad Loan Funded Amount: 
select concat(format(sum(loan_amount)/1000000,2), ' M') 'Bad Loan Funded Amount' from 
bankloan where loan_status in ('Charged off'); 
Bad Loan Amount Received: 
select concat(format(sum(total_payment)/1000000,2), ' M') 'Bad Loan Received Amount' from 
bankloan where loan_status in ('Charged off'); 
LOAN STATUS 
select loan_status 'Loan Status', concat(format(count(id)/1000, 2),' K') 'Total Applications', 
concat(format(sum(loan_amount)/1000000, 2), ' M') 'Total Funded Amount', 
concat(format(sum(total_payment)/1000000, 2), ' M') 'Total Amount Received', 
concat(format(avg(int_rate)*100, 2),' %') 'Average Interest Rate', 
concat(format(avg(dti)*100, 2),' %') 'Average DTI' from bankloan group by loan_status; 
select loan_status 'Loan Status', 
concat(format(sum(loan_amount)/1000000, 2), ' M') 'MTD Total Funded Amount', 
concat(format(sum(total_payment)/1000000, 2), ' M') 'MTD Total Amount Received' 
from bankloan where month(issue_date) = 12 group by loan_status; 
B: BANK LOAN REPORT | OVERVIEW 
MONTH 
Monthly trends by Issue Date: 
select  month(issue_date) 'Month No.', monthname(issue_date) 'Month Name', 
        concat(format(count(id)/1000,2),' K') 'Total Applications', 
        concat(format(sum(loan_amount)/1000000,2), ' M') 'Total Funded Amount', 
        concat(format(sum(total_payment)/1000000,2), ' M') 'Total Amount Received' 
from bankloan 
group by month(issue_date), monthname(issue_date)  
order by month(issue_date); 
 
 
 
 
STATE 
  select  address_state as State, 
        count(id) 'Total Applications', 
        concat(format(sum(loan_amount)/1000000,2), ' M') 'Total Funded Amount', 
        concat(format(sum(total_payment)/1000000,2), ' M') 'Total Amount Received' 
from bankloan  
group by State order by count(id) desc; 
 
TERM 
select  term Term, 
       concat(format(count(id)/1000,2),' K') 'Total Applications', 
        concat(format(sum(loan_amount)/1000000,2), ' M') 'Total Funded Amount', 
        concat(format(sum(total_payment)/1000000,2), ' M') 'Total Amount Received'  
from bankloan 
group by term order by term; 
 
EMPLOYEE LENGTH 
select  emp_length 'Employee length', 
         concat(format(count(id)/1000,2),' K') 'Total Applications', 
         concat(format(sum(loan_amount)/1000000,2), ' M') 'Total Funded Amount', 
        concat(format(sum(total_payment)/1000000,2), ' M') 'Total Amount Received'  
from bankloan 
     group by emp_length order by emp_length; 
PURPOSE 
select  purpose 'Loan Purpose', 
count(id) 'Total Applications', 
concat(format(sum(loan_amount)/1000000,2), ' M') 'Total Funded Amount', 
concat(format(sum(total_payment)/1000000,2), ' M') 'Total Amount Received' 
from bankloan 
group by purpose order by purpose; 
HOME OWNERSHIP 
select home_ownership 'Home Ownership', 
count(id) 'Total Applications', 
concat(format(sum(loan_amount)/1000000,2), ' M') 'Total Funded Amount', 
concat(format(sum(total_payment)/1000000,2), ' M') 'Total Amount Received' 
from bankloan  group by home_ownership order by count(id) desc; 
 
 
 
Note: We have applied multiple Filters on all the dashboards. We can check the results for 
the filters as well by modifying the query and comparing the results. 
For e.g 
See the results when we choose the Grade A in the filters for dashboards. 
select  purpose 'Loan Purpose', 
        count(id) 'Total Applications', 
        concat(format(sum(loan_amount)/1000000,2), ' M') 'Total Funded Amount', 
        concat(format(sum(total_payment)/1000000,2), ' M') 'Total Amount Received' 
from bankloan 
Where grade =  "A" 
group by purpose order by purpose; 
 
select  emp_length 'Employee length', 
         concat(format(count(id)/1000,2),' K') 'Total Applications', 
         concat(format(sum(loan_amount)/1000000,2), ' M') 'Total Funded Amount', 
        concat(format(sum(total_payment)/1000000,2), ' M') 'Total Amount Received'  
from bankloan 
Where grade =  "A" 
 group by emp_length order by emp_length; 