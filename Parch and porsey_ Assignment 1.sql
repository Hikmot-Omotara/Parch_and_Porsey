
CREATE TABLE region(
       id SERIAL PRIMARY KEY,
	   name VARCHAR (100) UNIQUE
);


CREATE TABLE sales_rep(
       id SERIAL PRIMARY KEY,
	   name VARCHAR (100) UNIQUE,
	   region_id INT,
	   FOREIGN KEY (region_id) REFERENCES region(id)	   
);

CREATE TABLE accounts(
       id SERIAL PRIMARY KEY,
	   name VARCHAR (100) UNIQUE,
	   website VARCHAR (255),
	   lat DECIMAL(10, 6),
	   long DECIMAL(10, 6),
	   primary_poc VARCHAR(150),
	   sales_rep_id INT,
	   FOREIGN KEY (sales_rep_id) REFERENCES sales_rep(id)	   
);


CREATE TABLE orders(
       id SERIAL PRIMARY KEY,
	   standard_qty NUMERIC (10),
	   poster_qty NUMERIC (10),
	   total NUMERIC (1000),
	   standard_amt_usd NUMERIC (1000),
	   gloss_amt_usd NUMERIC (1000),
	   poster_amt_usd NUMERIC (1000),
	   total_amt_usd NUMERIC (1000),
	   account_id INT,
	   FOREIGN KEY (account_id) REFERENCES accounts(id)	   
);


CREATE TABLE web_events(
            id SERIAL PRIMARY KEY,
			occured_at INT,
			channel VARCHAR (1000),
			account_id INT,
			FOREIGN KEY (account_id) REFERENCES accounts(id)
);

INSERT into region (id)
VALUES ('1'),('2'),('3'),('4');

DELETE FROM region
WHERE id IN (1,2,3,4);


INSERT into region (name)
VALUES ('West'),('East'),('South'),('North');

INSERT into sales_rep (name)
VALUES ('Biliki'),('Sukroh'),('Adedami'),('Seide'),(Dumininu);

DELETE FROM sales_rep
WHERE name IN ('Biliki', 'Sukroh', 'Adedami', 'Seide', 'Dumininu');

INSERT into sales_rep (name, region_id)
VALUES ('Biliki', '3'),
  ('Sukroh','3'),
  ('Adedami','4'),
  ('Seide','5'),
  ('Dumininu','6');
	

INSERT into accounts(name,website,lat,long,primary_poc,sales_rep_id)
       VALUES ('Dickson', 'www.dickson.com',44.123,-77.23,'Ernest',9),
	           ('Aldi', 'www.aldi.com',22.454,-54.76,'Foster',7),
			   ('Addide', 'www.addide.com',89.123,-45.34,'Alhassan',8),
			   ('Bokku', 'www.bokku.com',54.123,-54.23,'Jay',10),
			   ('Jendol', 'www.jendol.com',23.123,-56.24,'Ernest',11);

INSERT into orders
(standard_qty,poster_qty,total,standard_amt_usd,gloss_amt_usd,poster_amt_usd,total_amt_usd)
VALUES (10,15,14,700,250,400,1000),
       (15,19,18,600,800,500,900);

INSERT into web_events (occured_at,channel,account_id)
  VALUES('2019','delivery',1),
        ('2017','walk-in',2),
		('2016','delivery',3);



































































