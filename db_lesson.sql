-- Q1

create table departments(
    -> department_id int unsigned primary key not null auto_increment,
    -> name varchar(20) not null,
    -> creat_at timestamp default current_timestamp,
    -> updated_at timestamp default current_timestamp on update current_timestamp
    -> );

-- Q2

alter table people add department_id int usigned after email;

-- Q3

insert into departments (name) values
    -> ('営業'),
    -> ('開発'),
    -> ('経理'),
    -> ('人事'),
    -> ('情報システム');

insert into people (name, department_id) values
    -> ('たかし', 1),
    -> ('ひろし', 1),
    -> ('むさし', 1),
    -> ('やばし', 2),
    -> ('ばさし', 2),
    -> ('とりさし', 2),
    -> ('あごだし', 2),
    -> ('つよし', 3),
    -> ('こうし', 4),
    -> ('しろだし', 5);

insert into reports (person_id, content)
    -> values
    -> (7, '日報はいます、お願いします。'),
    -> (8, '日報を書いているとなりの人'),
    -> (8, '連続で日報を書くおじさん'),
    -> (16, 'しろだしをいれると風味がいいよ'),
    -> (13, '魚介だしもおいしいこのごろ'),
    -> (12, 'おなかを壊すかもしれないから気を付けて'),
    -> (10, 'カステラパンケーキおいしかった'),
    -> (9, 'そろそろ書くことがない'),
    -> (11, '割と食べやすくていい'),
    -> (15, '日報はこれにておわり');

-- Q4

update people set department_id = 2 where person_id = 1;
update people set department_id = 4 where person_id = 2;
update people set department_id = 1 where person_id = 3;
update people set department_id = 3 where person_id = 4;
update people set department_id = 5 where person_id = 6;

-- Q5

select name, age from people where gender = 1 order by age desc;

-- Q6

peopleのテーブルから事業所IDが1(営業)の人の名前とemail、年齢を抽出して
レコードの作成時間が昇順になるように並び替える。

-- Q7

select name
from people
    ->where (age between 20 and 29 and gender = 2)
    ->or (age between 40 and 49 and gender = 1);

-- Q8

select * from people
    -> where department_id = 1
    -> order by age asc;

-- Q9

select avg(age) as average_age from people where gender = 2 and department_id = 2;

-- Q10

select p.name, p.department_id, r.content
    ->from people p join reports r on p.person_id = r.person_id;

-- Q11

select p.name from people p
    ->left join reports r
    ->on p.person_id = r.person_id
    ->where r.persom_id is null;