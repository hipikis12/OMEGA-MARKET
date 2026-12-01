-- OMEGA MARKET — permissões da API (Data API / PostgREST).
-- Projetos novos do Supabase não liberam mais as tabelas do schema public
-- automaticamente para os papéis da API. Sem isto aparece:
--   "permission denied for table settings"
-- Pode rodar quantas vezes quiser (idempotente).

grant usage on schema public to anon, authenticated, service_role;

-- Backend (Cloudflare Functions com a secret key): acesso total
grant all on all tables    in schema public to service_role;
grant all on all sequences in schema public to service_role;
grant execute on function public.create_order(uuid, uuid[], text, text)        to service_role;
grant execute on function public.apply_payment(uuid, text, text, int, jsonb)    to service_role;
grant execute on function public.owns_product(uuid, uuid)                       to service_role;
alter default privileges in schema public grant all on tables    to service_role;
alter default privileges in schema public grant all on sequences to service_role;

-- Leitura pública só do catálogo (o RLS ainda filtra: só produtos publicados)
grant select on public.categories, public.products, public.reviews, public.settings to anon, authenticated;
-- Usuário logado lê apenas o que é dele (RLS)
grant select on public.profiles, public.orders, public.order_items to authenticated;
