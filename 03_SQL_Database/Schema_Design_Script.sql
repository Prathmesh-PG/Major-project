# CREATING DATABASE
create database Black_Friday;
use Black_Friday;

# CREATING CUSTOMERS TABLE
create table customers (
User_Id varchar(10) Primary key,
Age varchar(10) not null,
Gender char(1) not null,
Occupation int not null,
City_Category char(1) not null,
Stay_In_Current_City_Years varchar(2) not null,
Marital_Status int not null);
# CREATING PRODUCTS TABLE
create table products (
Product_Id varchar(20) Primary Key,
Product_Category_1 int not null,
Product_Category_2 int ,
Product_Category_3 int );

# CREATING TRANSACTIONS TABLE
create table transactions (
User_Id varchar(10),
Product_Id Varchar(20),
Purchase int not null,
primary key (User_Id , Product_Id),
foreign key (User_Id)
	references customers(User_Id),
foreign key (Product_Id)
	references products(Product_Id),
check (Purchase > 0) );    