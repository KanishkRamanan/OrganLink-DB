SELECT donor_ID, Name, blood_group, organs_eligible
FROM Donor
WHERE consent_status = 'Yes' AND donor_status = 'Alive';

select name, blood_group, 'donor' as role from donor
union
select name, blood_group, 'recipient' as role from recipient;

select d.name, o.organ_type, o.availability_status
from donor d
left join organ o on d.donor_id = o.donor_id;

/*
create view match_summary as
select m.match_id, d.name as donor_name, r.name as recipient_name,
       o.organ_type, m.status, m.match_date
from match_log m
join donor d on m.donor_id = d.donor_id
join recipient r on m.recipient_id = r.recipient_id
join organ o on m.organ_id = o.organ_id;*/

select * from match_summary;

drop procedure if exists show_high_urgency;
delimiter //
create procedure show_high_urgency()
begin
   declare done int default 0;
   declare r_name varchar(50);
   declare cur cursor for
      select name from recipient where medical_urgency_level = 'high';
   declare continue handler for not found set done = 1;

   open cur;
   read_loop: loop
      fetch cur into r_name;
      if done then
         leave read_loop;
      end if;
      select concat('High urgency recipient: ', r_name) as message;
   end loop;
   close cur;
end //
delimiter ;

drop trigger if exists update_organ_status;
delimiter //
create trigger update_organ_status
after update on match_log
for each row
begin
   if new.status = 'completed' then
      update organ
      set availability_status = 'transplanted'
      where organ_id = new.organ_id;
   end if;
end //
delimiter ;