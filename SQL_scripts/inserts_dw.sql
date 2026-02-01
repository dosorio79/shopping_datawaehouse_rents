--Insert address data: 3 address customer and 3 address shopping_adress
insert into shopping_rents.dim_address
(address, zip, city)
values
('Rua A , nº123', '4000-001', 'Porto'),--shopping_address
('Rua B , nº 888','4000-089','Porto'), --shopping_address
('Avenida C nº400', '1000-098', 'Lisboa'), --shopping_address
('Rua D , nº222', '4000-003', 'Porto'), --customer_address
('Rua E , nº333', '4001-019', 'Ermesinde'), --customer_address
('Rua F , nº444', '4015-004', 'Matosinhos'); --customer_address

-- Insert 3 shopping data
insert into shopping_rents.dim_shopping
(shopping_name,address_id)
values
('Norte AAA',1),
('Alameda BBB',2),
('Colombo CCC',3);

-- Insert 3 shop data
insert into shopping_rents.dim_shop
(shop_number, shop_type, shop_sqm)
values
('L02.1T','P', '155.09'),
('L02.2T', 'P', '300'),
('L02.3T', 'P', '250');

-- Insert 3 customer data
select * from shopping_rents.dim_customer;
insert into shopping_rents.dim_customer
(last_name, first_name, contact, vat, address_id)
values
('Teixeira A', 'Carlos', '99999999', 20022002, 4),
('Sampaio B', 'Sergio', '88888888', 203030202, 5),
('Fernandes C', 'Tiago', '77777777', 210232569, 6);

-- Insert 3 contract data
insert into shopping_rents.dim_contract
(rent,contract_start_date,contract_end_date,contract_number)
values
('1100', '2022-02-01', '2025-01-31', 'CUL/000/50'),
('2200', '2022-04-01', '2026-03-31', 'CUL/000/20'),
('3300', '2022-07-01', '2022-12-31', 'ATE/000/10');

-- Insert 3 fact data
insert into shopping_rents.fact_rents
(contract_id, shop_identifier, customer_id, shopping_id, date_id, rented_sqm, rent_due, utility_costs, total_due, rent_paid)
values
(3895,4582,3895,1,28756,75,10647.75,1064.78,11712.53,true),
(3894,4581,3894,1,28756,150,21219.0,2121.9,23340.9,false),
(3893,4580,3893,1,28756,150,18285.0,1828.5,20113.5,true);