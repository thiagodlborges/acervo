-- A página atual passa a ser sempre: página inicial + páginas por dia × dias marcados + ajuste manual.
-- Assim uma marcação errada nunca deixa a contagem "presa" num valor incorreto.
alter table acervo.metas_leitura add column ajuste int not null default 0;
update acervo.metas_leitura m set ajuste = m.pagina_atual - (m.pagina_inicial + m.paginas_por_dia *
  (select count(*) from acervo.metas_leitura_dias d where d.meta_id = m.id));
