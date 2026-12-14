-- Run once in a NEW, dedicated Supabase project's SQL editor as postgres.
-- The private schema is not exposed through the Data API. Only these RPCs are granted.
begin;
create schema if not exists nourish_private;
revoke all on schema nourish_private from public, anon, authenticated;
create table nourish_private.households (
 id uuid primary key default gen_random_uuid(), owner_id uuid not null references auth.users(id) on delete cascade,
 name text not null check (char_length(name) between 1 and 80),
 payload jsonb not null, revision bigint not null default 1,
 updated_at timestamptz not null default now(), invite uuid, invite_until timestamptz
);
create table nourish_private.members (
 user_id uuid primary key references auth.users(id) on delete cascade,
 household_id uuid not null references nourish_private.households(id) on delete cascade
);
alter table nourish_private.households enable row level security;
alter table nourish_private.members enable row level security;
revoke all on all tables in schema nourish_private from public, anon, authenticated;
create function nourish_private.valid_payload(p jsonb) returns boolean language sql immutable set search_path='' as $$
 select case when p is null or jsonb_typeof(p)<>'object' then false else
 octet_length(p::text)<=1500000 and p ?& array['edits','groceries','budget','prices','shopping','waterBudget']
 and (p - array['edits','groceries','budget','prices','shopping','waterBudget'])='{}'::jsonb
 and jsonb_typeof(p->'edits')='object' and jsonb_typeof(p->'groceries')='array'
 and jsonb_typeof(p->'budget')='number' and jsonb_typeof(p->'prices')='object'
 and jsonb_typeof(p->'shopping')='object' and jsonb_typeof(p->'waterBudget')='number' end;
$$;
revoke all on function nourish_private.valid_payload(jsonb) from public, anon, authenticated;
create function public.nourish_read() returns jsonb language plpgsql security definer set search_path='' as $$
declare h nourish_private.households; u uuid:=auth.uid();
begin
 if u is null then raise exception 'Sign in required'; end if;
 select a.* into h from nourish_private.households a join nourish_private.members m on m.household_id=a.id where m.user_id=u;
 if not found then return null; end if;
 return jsonb_build_object('id',h.id,'name',h.name,'revision',h.revision,'payload',h.payload,'updated_at',h.updated_at,'owner',h.owner_id=u,'members',(select count(*) from nourish_private.members where household_id=h.id));
end;$$;
create function public.nourish_create(p_name text,p_payload jsonb) returns jsonb language plpgsql security definer set search_path='' as $$
declare u uuid:=auth.uid(); hid uuid;
begin
 if u is null then raise exception 'Sign in required'; end if;
 if not nourish_private.valid_payload(p_payload) then raise exception 'Invalid shared data'; end if;
 if exists(select 1 from nourish_private.members where user_id=u) then raise exception 'Already in a household'; end if;
 insert into nourish_private.households(owner_id,name,payload) values(u,trim(p_name),p_payload) returning id into hid;
 insert into nourish_private.members values(u,hid);
 return public.nourish_read();
end;$$;
create function public.nourish_invite() returns jsonb language plpgsql security definer set search_path='' as $$
declare u uuid:=auth.uid(); h nourish_private.households;
begin
 if u is null then raise exception 'Sign in required'; end if;
 select * into h from nourish_private.households where owner_id=u for update;
 if not found then raise exception 'Household owner only'; end if;
 if (select count(*) from nourish_private.members where household_id=h.id)>=2 then raise exception 'Household already has two members'; end if;
 update nourish_private.households set invite=gen_random_uuid(),invite_until=now()+interval '30 minutes' where id=h.id returning * into h;
 return jsonb_build_object('code',h.invite,'expires',h.invite_until);
end;$$;
create function public.nourish_join(p_code uuid) returns jsonb language plpgsql security definer set search_path='' as $$
declare u uuid:=auth.uid(); h nourish_private.households;
begin
 if u is null then raise exception 'Sign in required'; end if;
 if exists(select 1 from nourish_private.members where user_id=u) then raise exception 'Already in a household'; end if;
 select * into h from nourish_private.households where invite=p_code and invite_until>now() for update;
 if not found then raise exception 'Invalid or expired invitation'; end if;
 if (select count(*) from nourish_private.members where household_id=h.id)>=2 then raise exception 'Household full'; end if;
 insert into nourish_private.members values(u,h.id);
 update nourish_private.households set invite=null,invite_until=null where id=h.id;
 return public.nourish_read();
end;$$;
create function public.nourish_write(p_revision bigint,p_payload jsonb) returns jsonb language plpgsql security definer set search_path='' as $$
declare u uuid:=auth.uid(); hid uuid; h nourish_private.households;
begin
 if u is null then raise exception 'Sign in required'; end if;
 if not nourish_private.valid_payload(p_payload) then raise exception 'Invalid shared data'; end if;
 select household_id into hid from nourish_private.members where user_id=u;
 if not found then raise exception 'No household'; end if;
 select * into h from nourish_private.households where id=hid for update;
 -- Check membership again under household lock, including after revocation.
 if not exists(select 1 from nourish_private.members where user_id=u and household_id=hid) then raise exception 'No household'; end if;
 if h.revision<>p_revision or p_revision is null then return jsonb_build_object('conflict',true,'revision',h.revision); end if;
 update nourish_private.households set payload=p_payload,revision=revision+1,updated_at=now() where id=hid;
 return public.nourish_read();
end;$$;
create function public.nourish_remove_partner() returns jsonb language plpgsql security definer set search_path='' as $$
declare u uuid:=auth.uid(); hid uuid;
begin
 if u is null then raise exception 'Sign in required'; end if;
 select id into hid from nourish_private.households where owner_id=u for update;
 if not found then raise exception 'Household owner only'; end if;
 delete from nourish_private.members where household_id=hid and user_id<>u;
 update nourish_private.households set invite=null,invite_until=null where id=hid;
 return public.nourish_read();
end;$$;
revoke all on function public.nourish_read(),public.nourish_create(text,jsonb),public.nourish_invite(),public.nourish_join(uuid),public.nourish_write(bigint,jsonb),public.nourish_remove_partner() from public,anon,authenticated;
grant execute on function public.nourish_read(),public.nourish_create(text,jsonb),public.nourish_invite(),public.nourish_join(uuid),public.nourish_write(bigint,jsonb),public.nourish_remove_partner() to authenticated;
commit;
