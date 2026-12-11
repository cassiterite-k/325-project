-- Cass Krosby
-- Maya Everakes
-- Drew Xavier
-- 
-- CS 325 - Fall 2026
-- 13/11/26
-- -------------------

-- Drop all tables
drop table item_colors            cascade constraints;
drop table item                   cascade constraints;
drop table inventory              cascade constraints;
drop table store_classes_offered  cascade constraints;
drop table store                  cascade constraints;
drop table items_purchased        cascade constraints;
drop table customer               cascade constraints;
drop table student_class_enrolled cascade constraints;
drop table student                cascade constraints;
drop table client                 cascade constraints;
drop table artist_works           cascade constraints;
drop table artist                 cascade constraints;
drop table teacher                cascade constraints;
drop table staff                  cascade constraints;
drop table class                  cascade constraints;

-- Store: holds locations and hours for established stores
--  Connected to classes through store_classes_offered
--  Connected to items through an inventory
create table store (
    store_id    char(5)      not null check (store_id like('0____')),
    location    varchar2(20) not null ,
    store_hrs   varchar2(11) not null check (regexp_like(store_hrs, '[0-9]{2}:[0-9]{2}-[0-9]{2}:[0-9]{2}')) ,
    primary key (store_id)
);

-- Staff: Holds information about staff members
--  Can be a teacher or an artist, inclusive.
create table staff (
    staff_id    char(5) check (staff_id like('1____')),
    is_teacher  number(1,0)           ,
    is_artist   number(1,0)           ,
    staff_fname varchar2(10) not null ,
    staff_lname varchar2(10) not null ,
    art_dcpln   varchar2(20)          ,
    salary      number       not null ,
    store_id    char(5)      not null ,
    staff_email varchar2(40)          ,
    staff_phone char(10)              ,
    primary key (staff_id)            ,
    foreign key (store_id) 
     references store (store_id)
);

-- Class: Information about offered classes.
--  Multiple students can take a class (student_class_enrolled).
--  Multiple classes can be taught in multiple places (store_classes_offered).
create table class (
    class_id     char(5)               ,
    class_name   varchar2(40) not null ,
    class_cost   number       not null ,
    primary key (class_id)             
);

-- Teacher: Information about teachers.
--  Subtype of staff that teaches a class.
create table teacher (
    staff_id          char(5)     ,
    class_id          char(5)     ,
    crim_rec          number(1,0) ,
    offc_hrs          varchar2(11) not null check (regexp_like(offc_hrs, '[0-9]{2}:[0-9]{2}-[0-9]{2}:[0-9]{2}')) ,
    primary key       (staff_id)  ,
    foreign key       (staff_id)
     references staff (staff_id)  ,
    foreign key       (class_id)
     references class (class_id)
);

-- Artist: Information about artists.
--  Subtype of staff that makes and sells items.
create table artist (
    staff_id          char(5)      ,
    showcase          varchar2(40) ,
    commission        number       ,
    primary key       (staff_id)   ,
    foreign key       (staff_id)
     references staff (staff_id)
);

-- Client: Info about clients.
--  Can be student or customer, inclusive.
create table client (
    client_id    char(5) check (client_id like('2____')),
    is_student   number(1,0)  ,
    is_customer  number(1,0)  ,
    client_fname char(10)     ,
    client_lname char(10)     ,
    acct_bal     number       ,
    client_email varchar2(40) ,
    client_phone char(10)     ,
    primary key  (client_id)
);

-- Student: Student info
--  Subtype of client that takes classes.
create table student (
    client_id          char(5)      ,
    art_dcpln          varchar2(20) ,
    enrolled_len       number       ,
    primary key        (client_id)  ,
    foreign key        (client_id)
     references client (client_id)
);

-- Student_class_enrolled: Which students are enrolled to which classes.
--  Multiple students can take a class, and students can take multiple classes.
create table student_class_enrolled (
    client_id          char(5)                 ,
    class_id           char(5)                 ,
    primary key        (client_id, class_id)   ,
    foreign key        (client_id)
     references client (client_id)             ,
    foreign key        (class_id)
     references class  (class_id)
);

-- Customer: Info about clients who buy items.
--  Can purchase an item through items_purchased.
create table customer (
    client_id   char(5)     ,
    membership  char(20)    ,
    primary key (client_id)
);

-- Item: Items for sale.
--  Can be offered by an artist through artist_works.
--  Inventoried to stores via inventory.
--  Purchased by clients via items_purchased.
create table item (
    item_id     char(5)      ,
    item_name   varchar2(20) ,
    item_cost   number       ,
    primary key (item_id)    
);

-- Artist_works: Items made by artists.
--  Items can have multiple artists, and artists can make multiple items.
create table artist_works (
    staff_id           char(5)             ,
    item_id            char(5)             ,
    primary key        (staff_id, item_id) ,
    foreign key        (staff_id)
     references artist (staff_id)          ,
    foreign key        (item_id)
     references item   (item_id)
);

-- Items_purchased: Items that a client has purchased.
--  A client can purchase an item, and an item can be purchased by multiple clients.
create table items_purchased (
    client_id            char(5)              ,
    item_id              char(5)              ,
    purchase_date        date                 ,
    primary key          (client_id, item_id) ,
    foreign key          (client_id)
     references customer (client_id)          ,
    foreign key          (item_id)
     references item     (item_id)
);

-- Store_classes_offered: Class info per store.
--  A store can have multiple classes, and a class can have multiple stores.
--  Each store's class can have its own teacher.
create table store_classes_offered (
    store_id          char(5)              ,
    class_id          char(5)              ,
    teacher           char(5)     not null ,
    class_date        date        not null ,
    class_length      number      not null ,
    primary key       (store_id, class_id) ,
    foreign key       (store_id)
     references store (store_id)           ,
    foreign key       (class_id)
     references class (class_id)           ,
    foreign key (teacher)
     references staff (staff_id)       
);

-- Inventory: Items stocked by a store.
--  A store can have multiple items, and an item can be offered at multiple stores.
create table inventory (
    store_id          char(5)             ,
    item_id           char(5)             ,
    quantity          number              ,
    last_stocked      date                ,
    primary key       (store_id, item_id) ,
    foreign key       (store_id)
     references store (store_id)          ,
    foreign key       (item_id)
     references item  (item_id)
);

-- Item_colors: Colors that an item can come in.
create table item_colors (
    item_id          char(5)               ,
    item_color       varchar2(10)          ,
    primary key      (item_id, item_color) ,
    foreign key      (item_id)
     references item (item_id)
);
