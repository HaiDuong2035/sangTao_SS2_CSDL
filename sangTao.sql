-- Nạp / rút số tiền âm hoặc = 0
-- Rút / thanh toán vượt quá số dư
-- Trùng mã giao dịch
create database sang_tao;
use sang_tao;
create table users (
	user_id int auto_increment primary key,
    name varchar(50) not null,
    phone varchar(10) not null unique
);
create table wallet (
	id int auto_increment primary key,
    money decimal(18,5) check (money >= 0),
    user_id int,
    foreign key (user_id) references users(user_id)
);
create table history (
	id int auto_increment primary key,
    money decimal(18,5) check (money >= 0),
    withdraw decimal(18,5) check(withdraw >= 0),
    deposit decimal(18,5) check(deposit >= 0),
    payment decimal(18,5) check(payment >= 0),
    user_id int,
    foreign key (user_id) references users(user_id),
    date_history date default(current_date()),
    status_history tinyint default 1,
    constraint check_withdraw check(withdraw >= money),
    constraint check_deposit check(deposit >= money)
);