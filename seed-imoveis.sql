-- ============================================================
--  SEED — cadastra os 11 imóveis iniciais já com as fotos
--  Rode DEPOIS do supabase.sql. As fotos (img/...) são servidas
--  pelo próprio site na Vercel, então aparecem sem precisar subir
--  nada no Storage. Fotos novas que você adicionar pelo /admin vão
--  pro Storage automaticamente.
-- ============================================================
insert into public.imoveis (id,title,city,district,address,type,purpose,price,area,bed,bath,garage,suite,"desc",photos) values
('lz01','Ponto Comercial com Mezanino','Eusébio','Amador','R. Acilon Gonçalves Pinto, 345 - Amador - Eusébio/CE, CEP 61770-090','Comercial','Venda',160000,50,0,1,0,0,'Ponto comercial térreo com escada de acesso a mezanino e grande vão gradeado na fachada. Ótimo para loja, depósito ou escritório.','["img/imovel-1.png"]'),
('lz02','Ponto Comercial em Esquina Movimentada','Eusébio','Pedras','R. Manoel Gouvêia, s/n - Pedras - Eusébio/CE, CEP 61768-830','Comercial','Venda',200000,80,0,2,3,0,'Ponto comercial de esquina em área de grande fluxo, atualmente operando como barbearia. Fachada ampla e estacionamento à frente.','["img/imovel-2.png"]'),
('lz03','Loja Comercial Pronta','Eusébio','Mangabeira','R. do Cruzeiro, 1043 - Mangabeira - Eusébio/CE, CEP 61760-000','Comercial','Venda',180000,95,0,1,0,0,'Loja comercial com fachada em porcelanato, toldo e vitrine. Pronta para funcionar.','["img/imovel-3.png"]'),
('lz04','Salão/Studio de Beleza Montado','Eusébio','Tamatanduba','Av. Eusébio de Queiroz, 1450 - Tamatanduba - Eusébio/CE, CEP 61768-680','Comercial','Venda',140000,48,0,2,1,0,'Ponto comercial com fachada moderna, funcionando como studio de beleza. Vitrine de vidro e toldo.','["img/imovel-4.png"]'),
('lz05','Loja Comercial com Pavimento Superior','Eusébio','Coaçu','Estr. Barão de Aquiraz, 3193 - Coaçu - Eusébio/CE, CEP 60871-680','Comercial','Venda',170000,80,0,2,2,0,'Imóvel comercial amplo com loja térrea e pavimento superior. Fachada extensa, ideal para comércio de grande porte.','["img/imovel-5.png"]'),
('lz06','Ponto Comercial no Centro de Itaitinga','Itaitinga','Centro','R. Manoel de Souza, 215 - Centro - Itaitinga/CE, CEP 61880-071','Comercial','Venda',120000,45,0,1,0,0,'Ponto comercial térreo no centro de Itaitinga, área de bom fluxo. Ideal para varejo ou serviços.','["img/imovel-6.png"]'),
('lz07','Loja Comercial - Centro de Itaitinga','Itaitinga','Centro','R. Rodolfo Pereira Cavalcante, 132 - Centro - Itaitinga/CE, CEP 61800-550','Comercial','Venda',140000,50,0,1,0,0,'Loja comercial com fachada em bom estado e vitrine, pronta para funcionar. Localização central.','["img/imovel-7.png"]'),
('lz08','Loja em Galeria Comercial com Estacionamento','Itaitinga','Centro','R. Rodolfo Pereira Cavalcante, 200 - Centro - Itaitinga/CE, CEP 61880-000','Comercial','Venda',250000,90,0,2,0,0,'Loja em galeria comercial moderna com amplo estacionamento à frente e grande circulação.','["img/imovel-8.png"]')
on conflict (id) do nothing;
