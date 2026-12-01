-- =====================================================================
-- Texto junto al precio (campo editable "Unidad", "Docena", "Set", ...)
-- Ejecutar en Supabase > SQL Editor. Es seguro ejecutarlo más de una vez.
-- Ejecutar PRIMERO en pandora-qa, probar, y luego en pandora-boutique (producción).
-- =====================================================================

alter table public.products
  add column if not exists price_unit text not null default 'Unidad';

-- Ajuste inicial de los productos que ya se venden por docena, set, trío o dúo
-- (según cómo dice el nombre). Revisa y edita lo que haga falta desde el CMS.
update public.products set price_unit = 'Docena' where price_unit = 'Unidad' and name ilike '%(docena)%';
update public.products set price_unit = 'Set'    where price_unit = 'Unidad' and name ilike 'Set %';
update public.products set price_unit = 'Dúo'    where price_unit = 'Unidad' and name ilike '%(dúo)%';
