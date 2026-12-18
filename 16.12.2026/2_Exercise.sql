use client_db;

-- 1. Создание таблицы student_presents
create table student_presents (
  id int auto_increment primary key,
  student_id int unsigned not null,
  subject_id int unsigned not null,
  date date not null,
  present tinyint(1) not null default 1,
  foreign key (student_id) references students(id),
  foreign key (subject_id) references subjects(id),
  unique (student_id, subject_id, date)
);

-- 2. Заполнение таблицы произвольными значениями
insert into student_presents (student_id, subject_id, date, present)
select 
  st.id, 
  ss.subject_id, 
  ss.date, 
  if(rand() > 0.25, 1, 0)
from students st
cross join subject_schedules ss;

-- 3. Отчёт о посещаемости студентов по дисциплинам
select 
  st.firstname, 
  st.lastname, 
  sub.name as subject,
  count(*) as total_classes,
  sum(sp.present = 1) as attended,
  sum(sp.present = 0) as missed,
  round(sum(sp.present = 1) * 100 / count(*), 2) as attendance_pct
from student_presents sp
join students st on sp.student_id = st.id
join subjects sub on sp.subject_id = sub.id
group by st.id, sub.id
order by st.lastname, sub.name;
