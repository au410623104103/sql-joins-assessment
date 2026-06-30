 MySQL  JS > \sql
Switching to SQL mode... Commands end with ;
 MySQL  SQL > \c root@localhost
Creating a session to 'root@localhost'
Fetching global names for auto-completion... Press ^C to stop.
Your MySQL connection id is 12 (X protocol)
Server version: 8.0.46 MySQL Community Server - GPL
No default schema selected; type \use <schema> to set one.
 MySQL  localhost:33060+ ssl  SQL > create database sqljoinsassessment;                             create database sqljoinsassessment;
Query OK, 1 row affected (0.0299 sec)
 MySQL  localhost:33060+ ssl  SQL > use sqljoinsassessment;
Default schema set to `sqljoinsassessment`.
Fetching global names, object names from `sqljoinsassessment` for auto-completion... Press ^C to stop.
 MySQL  localhost:33060+ ssl  sqlj... SQL > create table employees (emp_id int primary key, emp_name varchar(50), dept_id int, salary int);
Query OK, 0 rows affected (0.0538 sec)
 MySQL  localhost:33060+ ssl  sqlj... SQL > create table departments (dept_id int primary key, dept_name varchar(50));
Query OK, 0 rows affected (0.0454 sec)
 MySQL  localhost:33060+ ssl  sqlj... SQL > insert into employees (emp_id, emp_name, dept_id, salary) values (1,'karim',101,45000),(2,'bhavya',102,52000),(3,'pooja',101,47000),(4,'bindhu',103,39000),(5,'bunny',null,41000),(6,'minnu',104,55000);
Query OK, 6 rows affected (0.0298 sec)

Records: 6  Duplicates: 0  Warnings: 0
 MySQL  localhost:33060+ ssl  sqlj... SQL > insert into departments (dep_tid, dept_name) values (101,'sales'),(102,'hr'),(103,'it'),(105,'marketing');
ERROR: 1054: Unknown column 'dep_tid' in 'field list'
 MySQL  localhost:33060+ ssl  sqlj... SQL > insert into departments (dept_id, dept_name) values (101,'sales'),(102,'hr'),(103,'it'),(105,'marketing');
Query OK, 4 rows affected (0.0273 sec)

Records: 4  Duplicates: 0  Warnings: 0
 MySQL  localhost:33060+ ssl  sqlj... SQL > select * from employees;
+--------+----------+---------+--------+
| emp_id | emp_name | dept_id | salary |
+--------+----------+---------+--------+
|      1 | karim    |     101 |  45000 |
|      2 | bhavya   |     102 |  52000 |
|      3 | pooja    |     101 |  47000 |
|      4 | bindhu   |     103 |  39000 |
|      5 | bunny    |    NULL |  41000 |
|      6 | minnu    |     104 |  55000 |
+--------+----------+---------+--------+
6 rows in set (0.0009 sec)
 MySQL  localhost:33060+ ssl  sqlj... SQL > select * from departments;
+---------+-----------+
| dept_id | dept_name |
+---------+-----------+
|     101 | sales     |
|     102 | hr        |
|     103 | it        |
|     105 | marketing |
+---------+-----------+
4 rows in set (0.0007 sec)
 MySQL  localhost:33060+ ssl  sqlj... SQL > select e.emp_name, d.dept_name, e.salary from employees e inner join departments d on e.dept_id = d.dept_id;
+----------+-----------+--------+
| emp_name | dept_name | salary |
+----------+-----------+--------+
| karim    | sales     |  45000 |
| bhavya   | hr        |  52000 |
| pooja    | sales     |  47000 |
| bindhu   | it        |  39000 |
+----------+-----------+--------+
4 rows in set (0.0010 sec)
 MySQL  localhost:33060+ ssl  sqlj... SQL > select e.emp_name, d.dept_name, e.salary from employees e left join departments d on e.dept_id = d.dept_id;
+----------+-----------+--------+
| emp_name | dept_name | salary |
+----------+-----------+--------+
| karim    | sales     |  45000 |
| bhavya   | hr        |  52000 |
| pooja    | sales     |  47000 |
| bindhu   | it        |  39000 |
| bunny    | NULL      |  41000 |
| minnu    | NULL      |  55000 |
+----------+-----------+--------+
6 rows in set (0.0012 sec)
 MySQL  localhost:33060+ ssl  sqlj... SQL > select e.emp_name, d.dept_name, e.salary from employees e right join departments d on e.dept_id = d.dept_id;
+----------+-----------+--------+
| emp_name | dept_name | salary |
+----------+-----------+--------+
| pooja    | sales     |  47000 |
| karim    | sales     |  45000 |
| bhavya   | hr        |  52000 |
| bindhu   | it        |  39000 |
| NULL     | marketing |   NULL |
+----------+-----------+--------+
5 rows in set (0.0020 sec)
 MySQL  localhost:33060+ ssl  sqlj... SQL > select e.emp_name, d.dept_name, e.salary from employees e left join departments d on e.dept_id=d.dept_id union select e.emp_name, d.dept_name, e.salary from employees e right join departments d on e.dept_id=d.dept_id;
+----------+-----------+--------+
| emp_name | dept_name | salary |
+----------+-----------+--------+
| karim    | sales     |  45000 |
| bhavya   | hr        |  52000 |
| pooja    | sales     |  47000 |
| bindhu   | it        |  39000 |
| bunny    | NULL      |  41000 |
| minnu    | NULL      |  55000 |
| NULL     | marketing |   NULL |
+----------+-----------+--------+
7 rows in set (0.0023 sec)
 MySQL  localhost:33060+ ssl  sqlj... SQL > select e.* from employees e left join departments d on e.dept_id = d.dept_id where d.dept_id is null;
+--------+----------+---------+--------+
| emp_id | emp_name | dept_id | salary |
+--------+----------+---------+--------+
|      5 | bunny    |    NULL |  41000 |
|      6 | minnu    |     104 |  55000 |
+--------+----------+---------+--------+
2 rows in set (0.0012 sec)
 MySQL  localhost:33060+ ssl  sqlj... SQL > select d.* from departments d left join employees e on d.dept_id = e.dep_tid where e.emp_id is null;
ERROR: 1054: Unknown column 'e.dep_tid' in 'on clause'
 MySQL  localhost:33060+ ssl  sqlj... SQL > select d.* from departments d left join employees e on d.dept_id = e.dept_id where e.emp_id is null;
+---------+-----------+
| dept_id | dept_name |
+---------+-----------+
|     105 | marketing |
+---------+-----------+
1 row in set (0.0007 sec)
 MySQL  localhost:33060+ ssl  sqlj... SQL > select e.emp_name, d.dept_name, e.salary from employees e, departments d where e.dept_id = d.dept_id;
+----------+-----------+--------+
| emp_name | dept_name | salary |
+----------+-----------+--------+
| karim    | sales     |  45000 |
| bhavya   | hr        |  52000 |
| pooja    | sales     |  47000 |
| bindhu   | it        |  39000 |
+----------+-----------+--------+
4 rows in set (0.0012 sec)
 MySQL  localhost:33060+ ssl  sqlj... SQL > select e.emp_name, d.dept_name, e.salary from departments d right join employees e on d.dept_id = e.dept_id;
+----------+-----------+--------+
| emp_name | dept_name | salary |
+----------+-----------+--------+
| karim    | sales     |  45000 |
| bhavya   | hr        |  52000 |
| pooja    | sales     |  47000 |
| bindhu   | it        |  39000 |
| bunny    | NULL      |  41000 |
| minnu    | NULL      |  55000 |
+----------+-----------+--------+
6 rows in set (0.0010 sec)
 MySQL  localhost:33060+ ssl  sqlj... SQL > select e.emp_name, d.dept_name, e.salary from departments d left join employees e on d.dept_id = e.dept_id;
+----------+-----------+--------+
| emp_name | dept_name | salary |
+----------+-----------+--------+
| pooja    | sales     |  47000 |
| karim    | sales     |  45000 |
| bhavya   | hr        |  52000 |
| bindhu   | it        |  39000 |
| NULL     | marketing |   NULL |
+----------+-----------+--------+
5 rows in set (0.0013 sec)
 MySQL  localhost:33060+ ssl  sqlj... SQL > select e.emp_name, d.dept_name from employees e cross join departments d;
+----------+-----------+
| emp_name | dept_name |
+----------+-----------+
| karim    | marketing |
| karim    | it        |
| karim    | hr        |
| karim    | sales     |
| bhavya   | marketing |
| bhavya   | it        |
| bhavya   | hr        |
| bhavya   | sales     |
| pooja    | marketing |
| pooja    | it        |
| pooja    | hr        |
| pooja    | sales     |
| bindhu   | marketing |
| bindhu   | it        |
| bindhu   | hr        |
| bindhu   | sales     |
| bunny    | marketing |
| bunny    | it        |
| bunny    | hr        |
| bunny    | sales     |
| minnu    | marketing |
| minnu    | it        |
| minnu    | hr        |
| minnu    | sales     |
+----------+-----------+
24 rows in set (0.0015 sec)
 MySQL  localhost:33060+ ssl  sqlj... SQL > alter table employees add manager_id int;
Query OK, 0 rows affected (0.0444 sec)

Records: 0  Duplicates: 0  Warnings: 0
 MySQL  localhost:33060+ ssl  sqlj... SQL > update employees set manager_id=1 where emp_id in (2,3);
Query OK, 2 rows affected (0.0070 sec)

Rows matched: 2  Changed: 2  Warnings: 0
 MySQL  localhost:33060+ ssl  sqlj... SQL > update employees set manager_id=2 where emp_id in (4,5);
Query OK, 2 rows affected (0.0061 sec)

Rows matched: 2  Changed: 2  Warnings: 0
 MySQL  localhost:33060+ ssl  sqlj... SQL > update employees set manager_id=3 where emp_id=6;
Query OK, 1 row affected (0.0280 sec)

Rows matched: 1  Changed: 1  Warnings: 0
 MySQL  localhost:33060+ ssl  sqlj... SQL > select e.emp_name as employee, m.emp_name as manager from employees e left join employees m on e.manager_id = m.emp_id;
+----------+---------+
| employee | manager |
+----------+---------+
| karim    | NULL    |
| bhavya   | karim   |
| pooja    | karim   |
| bindhu   | bhavya  |
| bunny    | bhavya  |
| minnu    | pooja   |
+----------+---------+
6 rows in set (0.0016 sec)
 MySQL  localhost:33060+ ssl  sqlj... SQL > 