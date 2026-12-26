-- Run after schema.sql. Deletes all rows after 30 days without edits.
create extension if not exists pg_cron;
select cron.schedule('onubad-cleanup','0 18 * * *', $$
  delete from public.batches where (select last_activity from public.project where id=1) < now() - interval '30 days'
$$);
