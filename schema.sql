-- N&G GPS: esquema de base de datos para Supabase
create extension if not exists vector;

drop table if exists connections;
drop table if exists profiles;

create table profiles (
  id uuid primary key references auth.users,
  nombre text not null,
  yo text not null,
  busco text not null,
  embedding vector(1536)
);

create table connections (
  id bigint generated always as identity primary key,
  user_a uuid references profiles(id),
  user_b uuid references profiles(id),
  razon text,
  estado text default 'pendiente'
);

alter table profiles enable row level security;
alter table connections enable row level security;

create policy "ver perfiles" on profiles
  for select using (auth.role() = 'authenticated');
create policy "editar mi perfil" on profiles
  for all using (auth.uid() = id);
create policy "ver mis conexiones" on connections
  for select using (auth.uid() in (user_a, user_b));

-- Permisos para enviar y actualizar conexiones
create policy "crear mis solicitudes" on connections
  for insert with check (auth.uid() = user_a);
create policy "actualizar mis conexiones" on connections
  for update using (auth.uid() in (user_a, user_b));
