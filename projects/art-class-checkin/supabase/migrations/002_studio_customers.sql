-- Add the Studio Desk identity layer without rewriting class records or permissions.
create table art_checkin.people (
  id uuid primary key default gen_random_uuid(),
  student_id uuid unique references art_checkin.students deferrable initially deferred,
  adult_id uuid unique references art_checkin.adults deferrable initially deferred,
  display_name text check (length(trim(display_name)) between 1 and 160),
  phone text check (length(phone) <= 60),
  check (student_id is not null or adult_id is not null or display_name is not null)
);
create table art_checkin.households (
  id uuid primary key default gen_random_uuid(),
  name text not null check (length(trim(name)) between 1 and 160)
);
create table art_checkin.household_members (
  household_id uuid not null references art_checkin.households,
  person_id uuid not null references art_checkin.people,
  primary key (household_id, person_id)
);
create index household_members_person on art_checkin.household_members(person_id);

alter table art_checkin.people enable row level security;
alter table art_checkin.households enable row level security;
alter table art_checkin.household_members enable row level security;
revoke all on art_checkin.people, art_checkin.households, art_checkin.household_members
  from public, anon, authenticated, service_role;

-- Names and phones for linked people continue to come from the existing class editor.
-- On recovery an archived person may already point at the class record being inserted.
create function art_checkin.link_class_person() returns trigger
language plpgsql security definer set search_path = '' as $$
begin
  if tg_table_name = 'students' then
    insert into art_checkin.people(student_id) values (new.id) on conflict (student_id) do nothing;
  else
    insert into art_checkin.people(adult_id) values (new.id) on conflict (adult_id) do nothing;
  end if;
  return new;
end $$;
revoke all on function art_checkin.link_class_person() from public, anon, authenticated, service_role;
create trigger link_student_person after insert on art_checkin.students
  for each row execute function art_checkin.link_class_person();
create trigger link_adult_person after insert on art_checkin.adults
  for each row execute function art_checkin.link_class_person();
insert into art_checkin.people(student_id) select id from art_checkin.students;
insert into art_checkin.people(adult_id) select id from art_checkin.adults;

create function public.art_customer_search(p_session text, p_query text) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare
  term text := lower(trim(p_query));
  digits text;
  matches jsonb;
begin
  perform art_checkin.actor(p_session);
  if term is null or length(term) not between 1 and 100 then
    raise exception using errcode='PT422', message='Enter a search term of up to 100 characters.';
  end if;
  if term ~ '^[0-9() +.-]+$' then
    digits := regexp_replace(term, '[^0-9]', '', 'g');
  end if;
  with profiles as (
    select p.id, coalesce(p.display_name, s.data->>'name', a.data->>'name') as name,
      coalesce(p.phone, a.data->>'phone') as phone,
      p.student_id is not null as student, p.adult_id is not null as "pickupContact"
    from art_checkin.people p
    left join art_checkin.students s on s.id = p.student_id
    left join art_checkin.adults a on a.id = p.adult_id
  ), found as (
    select * from profiles
    where lower(name) = term or (length(term) >= 2 and strpos(lower(name), term) > 0) or
      (length(digits) >= 4 and strpos(regexp_replace(phone, '[^0-9]', '', 'g'), digits) > 0)
    order by lower(name), id limit 26
  )
  select coalesce(jsonb_agg(to_jsonb(f) || jsonb_build_object('households', (
    select coalesce(jsonb_agg(h.name order by h.name, h.id), '[]'::jsonb)
    from art_checkin.household_members m join art_checkin.households h on h.id = m.household_id
    where m.person_id = f.id
  )) order by lower(f.name), f.id), '[]'::jsonb) into matches from found f;
  return jsonb_build_object('people', matches - 25, 'hasMore', jsonb_array_length(matches) > 25);
end $$;

create function public.art_studio_write(p_session text, p_operation uuid, p_action text, p_input jsonb) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare
  actor jsonb := art_checkin.actor(p_session);
  fingerprint text := md5(p_action || p_input::text);
  previous art_checkin.operations;
  label text := trim(p_input->>'name');
  identifier uuid;
  member_ids uuid[];
  saved jsonb;
begin
  if actor->>'role' <> 'admin' then
    raise exception using errcode='PT403', message='App administrator access required.';
  end if;
  if p_action not in ('customer.create','household.create') or p_action is null then
    raise exception using errcode='PT422', message='Unknown studio change.';
  end if;
  if label is null or length(label) not between 1 and 160 then
    raise exception using errcode='PT422', message='Enter a name of up to 160 characters.';
  end if;
  insert into art_checkin.operations(id,actor,fingerprint) values (p_operation,actor->>'email',fingerprint)
    on conflict do nothing;
  if not found then
    select * into strict previous from art_checkin.operations where id = p_operation;
    if previous.actor <> actor->>'email' or previous.fingerprint <> fingerprint then
      raise exception using errcode='PT409', message='This request ID belongs to a different change.';
    end if;
    return previous.result;
  end if;
  if p_action = 'customer.create' then
    insert into art_checkin.people(display_name, phone) values (label, nullif(trim(p_input->>'phone'), ''))
      returning id into identifier;
  else
    if jsonb_typeof(p_input->'personIds') is distinct from 'array' then
      raise exception using errcode='PT422', message='Choose people for the household.';
    end if;
    if jsonb_array_length(p_input->'personIds') not between 1 and 50 then
      raise exception using errcode='PT422', message='Choose between 1 and 50 household members.';
    end if;
    select array_agg(distinct value::uuid) into member_ids from jsonb_array_elements_text(p_input->'personIds');
    if (select count(*) from art_checkin.people where id = any(member_ids)) <> cardinality(member_ids) then
      raise exception using errcode='PT422', message='A selected customer no longer exists.';
    end if;
    insert into art_checkin.households(name) values (label) returning id into identifier;
    insert into art_checkin.household_members(household_id, person_id) select identifier, unnest(member_ids);
  end if;
  insert into art_checkin.events(operation_id,actor,subject_id,kind,after_value,actual_at)
    values (p_operation,actor->>'email',identifier,p_action,p_input,now());
  saved := jsonb_build_object('ok',true,'id',identifier,'operationId',p_operation,'recordedAt',now(),'value',label);
  update art_checkin.operations set result = saved where id = p_operation;
  return saved;
end $$;

revoke all on function public.art_customer_search(text,text), public.art_studio_write(text,uuid,text,jsonb)
  from public, anon, authenticated;
grant execute on function public.art_customer_search(text,text), public.art_studio_write(text,uuid,text,jsonb)
  to service_role;
update art_checkin.environment set schema_version = 2;
