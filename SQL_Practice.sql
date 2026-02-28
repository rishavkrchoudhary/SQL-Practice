create table person (ID DECIMAL, FIRSTNAME VARCHAR(90), AGE DECIMAL);

insert into person values(1, 'Rishav', 23);
insert into person values(2, 'Rachita', 23);
insert into person values(3, 'Gaurav', 24);

insert into person(AGE) values(20);
insert into person(ID, AGE) values(5, 34);
insert into person(FIRSTNAME, AGE) values('Ashish', 24);

update person set FIRSTNAME = 'Atul' where ID = 5;
update person set ID = 6 where FIRSTNAME = 'Ashish';
update person set FIRSTNAME = 'Sunil' where ID is null;

delete from person where ID is null;
delete from person where FIRSTNAME = 'Rishav';

drop table person;
DROP TABLE EMPLOYEE;

CREATE TABLE EMPLOYEE (
    ID DECIMAL,
    FIRST_NAME VARCHAR(90),
    LAST_NAME VARCHAR(90),
    AGE DECIMAL,
    SALARY DECIMAL,
    EMAIL VARCHAR(90)
);

INSERT INTO EMPLOYEE VALUES(1, 'RAMU', 'BTM', 22, 4000, 'R@G.IN');
INSERT INTO EMPLOYEE VALUES(2, 'RAVI', 'RAO', 24, 3000, 'R@G.IN');
INSERT INTO EMPLOYEE VALUES(3, 'MANU', 'BTM', 23, 5000, 'M@G.IN');
INSERT INTO EMPLOYEE VALUES(4, 'MURALI', 'RAO', 26, 5500, 'M@G.IN');
INSERT INTO EMPLOYEE VALUES(5, 'RAGHU', 'JD', 25, 2000, 'R@G.IN');
INSERT INTO EMPLOYEE VALUES(6, 'PAVAN', 'NAO', 28, 3500, 'P@G.IN');
INSERT INTO EMPLOYEE VALUES(7, 'ANU', 'JP', 21, 6000, 'A@G.IN');
INSERT INTO EMPLOYEE VALUES(8, 'SWETHA', 'NAO', 29, 5600, 'W@G.IN');
INSERT INTO EMPLOYEE VALUES(9, 'SUNITHA', 'JD', 32, 7000, 'SU@G.IN');

select * from EMPLOYEE where AGE between 22 and 28;
select * from EMPLOYEE where AGE not between 22 and 28;

select * from EMPLOYEE where FIRST_NAME like '%R%';
select  FIRST_NAME, AGE from EMPLOYEE;

select count(*) from EMPLOYEE;
select count(AGE) from EMPLOYEE;
select max(AGE) from EMPLOYEE;
select min(AGE) from EMPLOYEE;
select avg(AGE) from EMPLOYEE;
select sum(SALARY) from EMPLOYEE;

select * from employee order by SALARY;
select * from EMPLOYEE order by SALARY DESC;
select * from EMPLOYEE order by AGE, SALARY DESC;

select FIRST_NAME from EMPLOYEE where SALARY = 
(select max(SALARY) from EMPLOYEE);

select FIRST_NAME from EMPLOYEE where AGE = 
(select max(AGE) from EMPLOYEE);

select max(SALARY) from EMPLOYEE where SALARY <
(select max(SALARY) from EMPLOYEE);

select min(SALARY) from EMPLOYEE where SALARY >
(select min(SALARY) from EMPLOYEE);
select * from EMPLOYEE;