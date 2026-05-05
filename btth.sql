create database btth;
use btth;

create table Patients (
    Patient_ID varchar(5) primary key,
    Full_Name varchar(100) not null,
    Admission_Time datetime default current_timestamp 
);



create table Vitals_Logs (
    Log_ID int auto_increment primary key, 
    Patient_ID varchar(5),                
    Heart_Rate int check (Heart_Rate > 0),
    Blood_Pressure varchar(100),
    Record_Time datetime default current_timestamp,
    foreign key (Patient_ID) references Patients(Patient_ID)
);
create index idx_Vitals_Logs 
on Vitals_Logs(Patient_ID, Record_Time);
create view ER_Dashboard_View as 
select 
    p.Patient_ID,
    p.Full_Name,
    p.Admission_Time,

    coalesce(v.Heart_Rate, 'Pending') as Heart_Rate,
    coalesce(v.Blood_Pressure, 'Pending') as Blood_Pressure,
    v.Record_Time,

    case 
        when v.Heart_Rate > 120 or v.Heart_Rate < 50 then 'CRITICAL'
        when v.Heart_Rate is null then 'Pending'
        else 'STABLE'
    end as Urgency_Level
from Patients p
left join Vitals_Logs v 
    on p.Patient_ID = v.Patient_ID
    and v.Record_Time = (
        select max(v2.Record_Time)
        from Vitals_Logs v2
        where v2.Patient_ID = p.Patient_ID
    );
    
    
    -- tét
    insert into patients values ('bn001', 'nguyen van a', now());

insert into vitals_logs (patient_id, heart_rate, blood_pressure)
values ('bn001', 130, '120/80');

select * from er_dashboard_view;
update er_dashboard_view
set heart_rate = 80
where patient_id = 'bn001';