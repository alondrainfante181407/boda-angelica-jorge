-- Ejecutar en un proyecto dedicado. Crear usuarios de los novios desde Authentication > Users.
insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types) values ('recuerdos','recuerdos',false,52428800,array['image/*','video/*']) on conflict (id) do nothing;
create policy "Invitados suben" on storage.objects for insert to anon,authenticated with check (bucket_id='recuerdos' and name ~ '^[0-9a-f-]+[.][a-zA-Z0-9]+$');
create policy "Invitados ven" on storage.objects for select to anon,authenticated using (bucket_id='recuerdos');
create policy "Novios eliminan" on storage.objects for delete to authenticated using (bucket_id='recuerdos' and (auth.jwt()->'app_metadata'->>'boda_admin')='true');
-- Sustituir correo y ejecutar para cada novio:
-- update auth.users set raw_app_meta_data=coalesce(raw_app_meta_data,'{}'::jsonb)||'{"boda_admin":true}'::jsonb where email='CORREO';
