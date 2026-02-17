-- DDL (DATA DEFINITION LANG) CREATE DROP ALTER TRUNCATE COMMENT RENAME
-- DML (DATA MODIFICATION LANG) INSERT UPDATE DELETE
-- TCL (TRANSACTION CONTROL) COMMIT SAVEPOINT ROLLBACK BEGINTRANSACTION
-- DQL (DATA QUERY LANG) SELECT FORM WHERE GROUPBY HAVING DISTINCT ORDERBY LIMIT
-- DCL (DATA CONTROL LANG) GRANT REVOKE

-- DATATYPES
-- NUMERIC 
  -- EXACT BIGINT INT SMALLINT TINYINT DECIMAL NUMERIC
  -- APPROX FLOAT REAL
-- STRING
  -- CHAR VARCHAR VARCHAR(max) TEXT
    -- UNICODE string NCHAR NVARCHAR
-- DATE N TIME
  -- DATE TIME DATETIME TIMESTAMP
-- BINARY
  -- BINARY VarBinary Image
-- BOOLEAN
  -- 1 TRUE 0 FALSE

--OPERATORS
  -- ARTH +-*/%
  -- COMPARISON =,!=,<>,<,>,<=,>=
  -- LOGICAL AND OR NOT
  -- BITWISE &,|,^,~,<<,>>
  -- COMPOUND += -= *= /= %=
  -- Specials BETWEEN AND IN LIKE IS NULL EXISTS

SET SQL_SAFE_UPDATES = 0;

SHOW DATABASES;

CREATE IF NOT EXISTS DATABASE db;

USE db;

SHOW TABLES;

CREATE TABLE IF NOT EXISTS table (
  id INTEGER PRIMARY KEY AUTO_INCREMENT, 
  u_id VARCHAR(32),
  u_name CHAR(32),
  quote TEXT,
  gender ENUM ('male','female'),
  float FLOAT,
  double DOUBLE,
  decimal DECIMAL,
  bool BOOLEAN,
  time TIME,
  date DATE,
  dt DATETIME,
  timestamp TIMESTAMP,
  
  constraints  DEFAULT .... PRIMARY KEY FOREIGN KEY UNIQUE NOT NULL,
  CONSTRAINT id_constraint CHECK (condition),
  CONSTRAINT name_constraint UNIQUE (first_name, last_name),

  --RELATIONSHIP IN SQL CAN BE 1:1 one to one, 1:n one to many, n:1 many to one, n:m many to many
  --to make relations 
  --create table2 with alt_id
  
  FOREIGN KEY (alt_id) REFERENCES table (id) -- this is to be declared in 2nd table, 1:n if alt_id is not UNIQUE
  
  --to have many to many realtions
  --create table3
  
  --t_main int
  --t_alt int
  PRIMARY KEY (t_main,t_alt),
  FOREIGN KEY (t_main) REFERENCES table (id), --t main connects to id
  FOREIGN KEY (t_alt) REFERENCES table (alt_id) -- t alt connects to alt
  
); 

INSERT INTO table (id,u_name...) VALUES (1,'name'....),
  (2,'name'....),
  (3,'name'....),
  (4,'name'....);

UPDATE ... SET x = whatever WHERE id = this;

DELETE FROM .... WHERE condition;

ALTER TABLE .... MODIFY COLUMN .... INTEGER;
ALTER TABLE .... RENAME COLUMN .... TO ....;
ALTER TABLE .... ADD COLUMN .... INTEGER;
ALTER TABLE .... DROP COLUMN .... ;
ALTER TABLE .... ADD CONSTRAINT ....;

TRUNCATE TABLE ....; --wipe table

DROP TABLE IF EXISTS ....; --delete table

SELECT * FROM table;

SELECT * FROM table LIMIT x; -- shows x results

SELECT this AS ALIAS FROM table; --for alias 

SELECT id,.... FROM ... WHERE x>y or = , < , <>(this is not equal) , AND , OR , XOR (for either this or that) , IS NOT NULL; -- conditions 

SELECT DISTINCT gender FROM table WHERE ....; --elimates duplicates

SELECT this FROM table WHERE age IN (1,100); --this gives in between range from 1 to 100

SELECT this FROM table WHERE name LIKE 'a%' '%a' '%a%'; --kinda like search %a gives the names that start with a AND a% gives name that end with a AND %a% gives names that have a in middle

SELECT SUM(price) AVG MIN MAX COUNT FROM .... WHERE ....; -- as the name implies sum gives total avg is average min minimum value max maximum value count number of items;

SELECT AVG(height) FROM .... GROUP BY gender; -- groups the result

SELECT gender,age,AVG(height) FROM .... GROUP BY gender,age; -- will group by gender and age

SELECT * FROM .... ORDER BY age ASC DESC; -- ordered list either ascending or descending 
SELECT * FROM .... ORDER BY age,name ASC; -- can use two but the first one  (age) is priority 

--JOINS

SELECT name,alt_name FROM table CROSS JOIN table2; --cross product of the tables

--INNER JOIN
SELECT name, alt_name FROM table INNER JOIN table2 ON table.id = table2.alt_id; -- join these two tables table on these two columns and match the records and show them
-- INNER JOIN ONLY DISPLAYS THE RECORDS WHICH MATCH empty or nulls are not shown

-- NATURAL JOIN is a typ of inner join it joins two tables on colums that match with name and data type and returns common values

-- OUTER JOIN combines left and right joins to give whole things as a output

SELECT name, alt_name FROM table LEFT JOIN table2 ON table.id = table2.alt_id; -- this is LEFT OUTER JOIN which will show the contents of left table (table) even if they dont match

SELECT name, alt_name FROM table RIGHT JOIN table2 ON table.id = table2.alt_id; -- this is RIGHT OUTER JOIN which will show the contents of right table (table2) even if they dont match

--to show SHARED info
SELECT t1.id AS Human1, t2.id AS Human2, alt_id AS SharedInfo FROM table3 t31 JOIN t32 ON t31.t_alt = t32.t_alt AND t31.t_main <> t32.t_main JOIN table t1.id ON t31.t_main JOIN table t2.id ON t32.t_main JOIN table2 ON t31.t_alt = t.alt_id; 
--idk what im doing but it works sum like this bro istg WHO MADE THIS SHIT BRUH WTF


-- 'UNION' CAN COMBINE TWO QUERYS IT WILL SHOW NULL IN THE OPTIONS THE ARE EMPTY MATCH
-- 'UNION ALL' combines all results and show duplicates or shows stuff twice
-- 'INTERSECT' only shows what is common between two querys kinda like a logical and
-- 'EXCEPT' will give only result that is present in FIRST QUERY 
