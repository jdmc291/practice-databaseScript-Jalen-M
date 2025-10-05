

drop table if exists rent, customer , bike;

create table customer (
customerID int primary key not null auto_increment,
firstname varchar(50),
lastname varchar(50)

);

create table bike(
bikeID int primary key not null auto_increment,
bikeName varchar(50),
isAvailable bool

);

create table rent(
customerID int,
bikeID int,
whenRented datetime,

primary key(customerID, bikeID),
foreign key(customerID) references customer(customerID),
foreign key(bikeID) references bike(bikeID)
);

insert into customer(firstname, lastname)
values ('Rodger', 'Smith'),
('Stan', 'Lee'),
('Peter', 'Parker'),
('Tony', 'Stark'),
('Luna', 'Snow');

insert into bike(bikeName, isAvailable)
values ('Slash+', false),
('2.0 Electric Bike', false),
('Freestyle BMX Bike', false),
('Mountain Bike', true),
('Magna Echo Ridge Mountain Bike', true),
('Racer Electric Bike', true);

insert into rent(customerID, bikeID, whenRented)
values (1, 2, '2025-10-11 13:17:17'),
(2, 3, '2025-09-14 13:17:17'),
(4,1,'2025-09-07 13:17:17');