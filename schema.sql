create table members(email text primary key check(email=lower(email)), is_admin boolean not null default false);
create table project(id int primary key default 1 check(id=1), meta jsonb not null default '{}', last_activity timestamptz not null default now());
create table batches(id text primary key, data jsonb not null);
insert into project default values;

create function my_email() returns text language sql stable as $$ select lower(auth.jwt()->>'email') $$;
create function is_member() returns boolean language sql stable security definer set search_path=public as $$ select exists(select 1 from members where email=my_email()) $$;
create function is_admin() returns boolean language sql stable security definer set search_path=public as $$ select exists(select 1 from members where email=my_email() and is_admin) $$;

alter table members enable row level security;
alter table project enable row level security;
alter table batches enable row level security;
create policy m_read on members for select to authenticated using (is_member());
create policy m_admin on members for all to authenticated using (is_admin()) with check (is_admin());
create policy p_read on project for select to authenticated using (is_member());
create policy p_write on project for update to authenticated using (is_member()) with check (is_member());
create policy b_read on batches for select to authenticated using (is_member());
create policy b_add on batches for insert to authenticated with check (is_admin());
create policy b_del on batches for delete to authenticated using (is_admin());
-- only the current holder can change a batch
create policy b_edit on batches for update to authenticated
  using (is_member() and data->>'owner'=my_email())
  with check (data->>'owner' in (my_email(),''));

-- claiming is atomic: it fails if the holder changed since you looked
create function claim_batch(bid text, expected text, who text) returns boolean
language plpgsql security definer set search_path=public as $$
begin
  if not is_member() then return false; end if;
  update batches set data=data||jsonb_build_object('owner',my_email(),'ownerName',who,'seen',floor(extract(epoch from now())*1000))
   where id=bid and data->>'owner'=expected;
  return found;
end $$;

create function touch() returns trigger language plpgsql security definer set search_path=public as $$
begin
  -- heartbeats do not count as activity
  if tg_op<>'UPDATE' or old.data->'rows' is distinct from new.data->'rows' then
    update project set last_activity=now() where id=1;
  end if;
  return null;
end $$;
create trigger batches_touch after insert or update on batches for each row execute function touch();

alter publication supabase_realtime add table batches, project;
