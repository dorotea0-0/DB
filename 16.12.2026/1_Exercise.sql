-- 1. Отчётная таблица об успеваемости студентов по каждому предмету
select st.firstname, st.lastname, sub.name as subject, sm.date, sm.mark
from student_marks sm
join students st on sm.student_id = st.id
join subjects sub on sm.subject_id = sub.id
order by st.lastname, sub.name, sm.date;

-- 2. Средний балл каждого студента по каждому предмету
select st.firstname, st.lastname, sub.name, round(avg(sm.mark), 2) as avg_mark
from student_marks sm
join students st on sm.student_id = st.id
join subjects sub on sm.subject_id = sub.id
group by st.id, sub.id
order by st.lastname, sub.name;

-- 3. Количество оценок каждого типа у каждого студента
select 
  st.firstname, 
  st.lastname,
  count(case when sm.mark = 2 then 1 end) as twos,
  count(case when sm.mark = 3 then 1 end) as threes,
  count(case when sm.mark = 4 then 1 end) as fours,
  count(case when sm.mark = 5 then 1 end) as fives
from students st
left join student_marks sm on st.id = sm.student_id
group by st.id
order by st.lastname;

-- 4. Самый успевающий и самый неуспевающий студент
(select st.firstname, st.lastname, round(avg(sm.mark), 2) as avg_mark
from students st
join student_marks sm on st.id = sm.student_id
group by st.id
order by avg_mark desc
limit 1)
union all
(select st.firstname, st.lastname, round(avg(sm.mark), 2) as avg_mark
from students st
join student_marks sm on st.id = sm.student_id
group by st.id
order by avg_mark asc
limit 1);

-- 5. Дисциплина, которая даётся легче всего всем студентам
select sub.name, round(avg(sm.mark), 2) as avg_mark
from subjects sub
join student_marks sm on sub.id = sm.subject_id
group by sub.id
order by avg_mark desc
limit 1;

-- 6. Расписание предметов на каждый день
select ss.date, group_concat(sub.name separator ', ') as subjects
from subject_schedules ss
join subjects sub on ss.subject_id = sub.id
group by ss.date
order by ss.date;
