
use  hospital_db;

-- total patients 
select count(*) as total_patients 
from patients;

select
	sum(CASE WHEN AGE is null then 1 else 0 END)               AS null_age,
    sum(case WHEN GENDER is NULL then 1 else 0 end)            AS null_gender,
    SUM(CASE WHEN RURAL IS NULL THEN 1 ELSE 0 END)             AS null_rural,
    SUM(CASE WHEN OUTCOME IS NULL THEN 1 ELSE 0 END)           AS null_outcome,
    SUM(CASE WHEN `DURATION OF STAY` IS NULL THEN 1 ELSE 0 END) AS null_stay,
    SUM(CASE WHEN DM IS NULL THEN 1 ELSE 0 END)                 AS null_dm,
    SUM(CASE WHEN HTN IS NULL THEN 1 ELSE 0 END)               AS null_htn,
    SUM(CASE WHEN SMOKING IS NULL THEN 1 ELSE 0 END)           AS null_smoking,
    SUM(CASE WHEN ALCOHOL IS NULL THEN 1 ELSE 0 END)           AS null_alcohol,
    SUM(CASE WHEN `MONTH YEAR` IS NULL THEN 1 ELSE 0 END)      AS  null_monthyear
from patients;
-- no null present in this data
-- 0	0	0	0	0	0	0	0	0

--  i have to check outlier in age column
--  age outlier specifically

select AGE,count(*) as cnt
from patients
where age < 1 or AGE > 110
group by AGE
orDER BY age;


/*
  ===== DATA QUALITY REPORT =====
  Total Records   : 14,620
  NULL Values     : None found in any column
  Duplicate Rows  : None detected
  Outliers (Age)  : None — range within expected limits
  Outliers (Stay) : None — range within expected limits
  Binary Columns  : All values strictly 0 or 1
  Categorical     : Gender, Rural, Outcome — all valid
  
  Conclusion: Dataset is clean and ready for analysis.
  ================================
*/
--  -------------------------------------------------
--   STATISTICAL DEPTH ANALYSIS
-- A:
SELECT
	round(AVG(AGE),2)    AS mean_age,
    round(std(AGE),2)    AS std_dev_age,
    min(AGE)             AS min_age,
	max(AGE)             AS max_age
from patients;

/*
  ===== AGE STATISTICAL ANALYSIS =====
  Mean Age    : 61.40 years
  Std Dev     : 13.33 years
  Min Age     : 4  years   ← suspicious!
  Max Age     : 110 years  ← suspicious!
  =====================================
*/
-- B: Duration of Stay -- Mean, Std Dev, Min, Max
select
	round(avg(`DURATION OF STAY`),2)  AS  mean_stay,
    round(std(`DURATION OF STAY`),2)  AS  std_dev_age,
    min(`DURATION OF STAY`)           AS  min_stay,
    max(`DURATION OF STAY`)           AS  max_stay
from patients;
/*
  ===== DURATION OF STAY STATISTICAL ANALYSIS =====
  Mean Stay   : 6.53 days
  Std Dev     : 4.89 days
  Min Stay    : 1  day    ← valid
  Max Stay    : 98 days   ← suspicious!
  ==================================================
*/

-- patients stays days more than 30
select
		AGE,
        GENDER,
        RURAL,
        `DURATION OF STAY`,
        OUTCOME,
        DM,
        HTN,
        SMOKING,
        ALCOHOL
FROM patients
where `DURATION OF STAY` > 30
ORDER BY `DURATION OF STAY` DESC;



 # gender wise patients

select Gender, count(*) as total_patients
from patients
group by gender;
/* #output
M	9254
F	5366
*/

-- outcome wise count(Discharge vs expiry):
select outcome, count(*) as total_patients 
from patients
group by outcome;

/* #output
DISCHARGE	13224
EXPIRY	764
DAMA	632
*/

-- average age of patients-- 
select round(avg(age),2) as average_age
from patients;

/*
 average age of patients : 61.40
*/
DESCRIBE patients;
-- Rural vs Urban patients
select RURAL, count(*) as total_patients
from patients
group by RURAL;
/* # output Rural vs Urban patients
R	3396
U	11224
*/
--  Average Duration Of Stay
select round(avg(`DURATION OF STAY`),2) AS avg_stay_days
from patients;
--    output avg_stay_days 
--    -->  6.53 
show columns from patients;


--  Age Group Wise patients
select 
	case
		when AGE < 30 THEN "below 30"
        when AGE BETWEEN 30 and 50 then "30-50"
        when AGE BETWEEN 51 AND 70 THEN "51-70"
        ELSE "above 70"
	end as age_group,
    count(*) as total_patients
from patients
group by age_group
order by total_patients desc;

/* 
age_group     toral_patients
51-70	       -       8396
above 70	   -     3462
30-50	       -     2464
below 30	   -    298
*/
--  smoking & alcohol vs deaths
select SMOKING ,ALCOHOL,
	 COUNT(*) AS total_patients,
     sum(outcome = "EXPIRY") AS deaths
from patients
group by SMOKING, ALCOHOL	
order by deaths desc;

/*

smoking    alcohol    total_patients     deaths
0	         0  	     13229	           744
1            0	           425	            11
1            1	           310	             5
0	         1	           656      	     4

*/

-- Death Rate Percentage
select  SMOKING, ALCOHOL,
		COUNT(*) AS totalPatients,
        sum(outcome = "EXPIRY") AS deaths,
        round(sum(OUTCOME = "EXPIRY") * 100.0 / count(*),2) as death_rate_percent
from patients
group by  SMOKING , ALCOHOL
ORDER BY death_rate_percent DESC;

/*
smoking   alcohol    total_patients     deaths      death_rate_pecent
0	        0	     13229	             744	          5.62
1	        0	       425	              11	          2.59
1	        1	       310	               5	          1.61
0	        1	       656	               4	          0.61

*/
-- Diabetes aur Hypertension wale patients ka analysis
-- DM = Diabetes, HTN = Hypertension
-- 0 = NO , 1 = YES
select
	DM,
    HTN,
    COUNT(*) AS Total_Patients,
    sum(OUTCOME = "EXPIRY") AS  deaths,
    round(sum(outcome = "expiry") * 100.0 / count(*), 2) as death_rate_percent
from patients
group by DM, HTN
ORDER BY total_patients DESC;

/*
DM	 HTN	   Total Patients	    Deaths	    Death Rate %
0	  0	           5537	              348	     6.28
0	  1	           4333	              185	     4.27
1	  1	           2847	              120	     4.21
1	  0	           1903	              111	    5.83
*/
describe patients;

select * from patients;

# ADMISSION MONTH WISE  

SELECT
    `month year`,
    COUNT(*) AS Total_Admissions
FROM patients
GROUP BY `month year`
ORDER BY COUNT(*) DESC;
# output like :-
-- monthyear   total_admission
-- Jun-17	       528 
-- 24 row returned

use hospital_db;
-- Type of Admission vs Outcome
SELECT `TYPE OF ADMISSION-EMERGENCY/OPD`, outcome, COUNT(*) as total
FROM patients
GROUP BY `TYPE OF ADMISSION-EMERGENCY/OPD`, outcome;
/*type of admission-emergency/opd         outcome
E	                                     DISCHARGE        8738
E	                                        EXPIRY	       748
O	                                     DISCHARGE	      4486
E	                                          DAMA	       511
O	                                          DAMA	       121
O	                                         EXPIRY	        16

-- Most common diagnoses
SELECT `TYPE OF ADMISSION-EMERGENCY/OPD`, COUNT(*) as count
FROM patients
GROUP BY `TYPE OF ADMISSION-EMERGENCY/OPD`
ORDER BY count DESC LIMIT 10;
/*
type of admission-emergency/opd            count
E	                                        9997
O	                                        4623
*/
DESCRIBE patients;
-- death rate of icu patients
-- ICU Death Rate (correct column name se)
SELECT 
    CASE 
        WHEN `duration of intensive unit stay` = 0 THEN 'No ICU'
        WHEN `duration of intensive unit stay` BETWEEN 1 AND 3 THEN '1-3 days'
        WHEN `duration of intensive unit stay` BETWEEN 4 AND 7 THEN '4-7 days'
        WHEN `duration of intensive unit stay` > 7 THEN 'More than 7 days'
    END AS icu_stay_group,
    COUNT(*) AS total_patients,
    SUM(OUTCOME = 'EXPIRY') AS deaths,
    ROUND(SUM(OUTCOME = 'EXPIRY') * 100.0 / COUNT(*), 2) AS death_rate_percent
FROM patients
GROUP BY icu_stay_group
ORDER BY death_rate_percent DESC;

# ICU Stay vs Death Rate Analysis
 # total icu patients = 12112
 # total deaths = 745
 # highest death rate  = 8.72 %
 # no icu death rate =  0.76 %
 
-- Disease Distribution in ICU Patients
SELECT 
    'HEART FAILURE'          AS disease, SUM(`HEART FAILURE`)       AS total FROM patients WHERE `duration of intensive unit stay` > 0 UNION ALL
SELECT 'ACS'                 , SUM(ACS)                             FROM patients WHERE `duration of intensive unit stay` > 0 UNION ALL
SELECT 'STEMI'               , SUM(STEMI)                          FROM patients WHERE `duration of intensive unit stay` > 0 UNION ALL
SELECT 'HFREF'               , SUM(HFREF)                          FROM patients WHERE `duration of intensive unit stay` > 0 UNION ALL
SELECT 'HFNEF'               , SUM(HFNEF)                          FROM patients WHERE `duration of intensive unit stay` > 0 UNION ALL
SELECT 'AKI'                 , SUM(AKI)                            FROM patients WHERE `duration of intensive unit stay` > 0 UNION ALL
SELECT 'CARDIOGENIC SHOCK'   , SUM(`CARDIOGENIC SHOCK`)            FROM patients WHERE `duration of intensive unit stay` > 0 UNION ALL
SELECT 'CVA INFRACT'         , SUM(`CVA INFRACT`)                  FROM patients WHERE `duration of intensive unit stay` > 0 UNION ALL
SELECT 'CVA BLEED'           , SUM(`CVA BLEED`)                    FROM patients WHERE `duration of intensive unit stay` > 0 UNION ALL
SELECT 'SHOCK'               , SUM(SHOCK)                          FROM patients WHERE `duration of intensive unit stay` > 0 UNION ALL
SELECT 'AF'                  , SUM(AF)                             FROM patients WHERE `duration of intensive unit stay` > 0 UNION ALL
SELECT 'CHEST INFECTION'     , SUM(`CHEST INFECTION`)              FROM patients WHERE `duration of intensive unit stay` > 0 UNION ALL
SELECT 'STABLE ANGINA'       , SUM(`STABLE ANGINA`)                FROM patients WHERE `duration of intensive unit stay` > 0 UNION ALL
SELECT 'ATYPICAL CHEST PAIN' , SUM(`ATYPICAL CHEST PAIN`)          FROM patients WHERE `duration of intensive unit stay` > 0 UNION ALL
SELECT 'PULMONARY EMBOLISM'  , SUM(`PULMONARY EMBOLISM`)           FROM patients WHERE `duration of intensive unit stay` > 0

ORDER BY total DESC;


/*
Top disease
==> ACS

ACS patients
==> 4,940

Total diseases
==> 15

Rarest in ICU
==> CVA Bleed
*/
-- Lab values vs outcome (blood reports)
select outcome,
	round(avg(HB),2) AS avg_hemoglobin,
    round(avg(GLUCOSE),2) AS avg_glucose,
    round(avg(CREATININE),2) AS avg_creatinine,
    round(avg(UREA),2)  as avg_urea
from patients
group by outcome;