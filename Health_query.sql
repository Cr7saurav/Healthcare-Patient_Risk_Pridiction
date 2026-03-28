Create Database Healthcare ;
use Healthcare;

create table diagnoses(
DiagnosisID int PRimary key,
DiagnosisName Varchar(255));

create table Outcomes(
OutcomeID int Primary key,
OutcomeName varchar(255));

Create Table Patients(
PatientID int primary key,
name varchar(255),
age int,
gender char(1),
DiagnosisID int,
AdmissionDate Date,
DischargeDate Date,
OutcomeID int,
TreatmentCost Decimal(10,2),
Foreign key (DiagnosisID) References Diagnoses(DiagnosisID),
Foreign key (OutcomeID) References Outcomes(OutcomeID));


Create table labs(
LabID int primary key,
PatientID int,
TestName Varchar(255),
Result varchar(255),
NormalRange VArchar(255),
Foreign Key (PatientID) References patients(PatientID));

-- Retrive Detailed patient lab History
Select p.patientID,p.name,d.diagnosisname,o.outcomename,l.testname,l.result,l.normalrange
from Patients p join diagnoses d on p.diagnosisid=d.DiagnosisID
join outcomes o on o.OutcomeID=p.OutcomeID join labs l on p.PatientID=l.PatientID
order by p.PatientID,l.TestName;

-- Average lab results by diagnosis
select D.DiagnosisName,l.TestName,floor(AVG(l.result))as Avg_Result from Patients p join
diagnoses d on p.DiagnosisID=d.DiagnosisID 
join labs l on l.PatientID=p.PatientID group by d.DiagnosisName,l.TestName;

Select * from labs;
-- abnormal 
select p.PatientID,p.name,count(*) as AbnormalCount from Patients p 
join labs l on p.PatientID=l.PatientID where
(l.TestName='Blood Suger' and l.Result>120) or
(l.TestName='Cholestrol' and l.Result>200) or
(l.TestName='Hemoglobin' and l.Result>13)
group by p.PatientID,p.name
order by AbnormalCount Desc;

-- Diagnosis cost highest

Select d.diagnosisname,sum(p.treatmentCost) as totalCost from Patients p
join diagnoses d on p.DiagnosisID=d.DiagnosisID
group by d.DiagnosisName order by totalCost Desc;

-- Paitents at Risk by age and Gender

Select p.patientID,p.name ,p.age,p.gender,d.diagnosisname,o.outcomename 
from Patients p join diagnoses d on p.DiagnosisID=d.DiagnosisID
join Outcomes o on p.OutcomeID=o.OutcomeID 
where o.OutcomeName!='Recovered' and p.age>65 and gender='M';

-- lab Trends Over Time For A specific Patients
select l.testname,l.result,p.admissiondate from
labs l join
patients p on l.PatientID=p.PatientID
where p.PatientID in (2,4,6,8,10,12,14)
order by p.AdmissionDate;

-- Distribuation of Outcomes By Diagnosis
Select d.diagnosisname,o.outcomename,count(*) as OutcomeCount from Patients p 
join Diagnoses d on p.DiagnosisID=d.DiagnosisID 
join Outcomes o on o.OutcomeID=p.OutcomeID
group by d.DiagnosisName,o.OutcomeName
Order by d.DiagnosisName,o.OutcomeName Desc;
