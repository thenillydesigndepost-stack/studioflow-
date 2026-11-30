# STUDIOFLOW — pacote inicial para migração segura

Este pacote contém:
- `index.html`: o aplicativo original recebido, preservado.
- `supabase_schema.sql`: estrutura inicial PostgreSQL com Row Level Security (RLS).
- `.env.example`: campos de referência para as credenciais públicas do projeto.

## Situação técnica encontrada

O ZIP original contém somente um `index.html` (120.973 bytes). O código:
- usa `localStorage` para guardar o estado do estúdio;
- tenta usar `claude.use('db')` e `claude.use('user')` para sincronização no ambiente Claude;
- possui uma tela de acesso local no próprio navegador.

A tela de acesso local não equivale à autenticação centralizada. E a tentativa de sincronização Claude não é uma integração Supabase. Portanto, o aplicativo deste pacote ainda NÃO está conectado ao Supabase e NÃO deve ser anunciado como multiusuário seguro.

## Próximos passos

1. Crie um projeto no Supabase.
2. No painel do projeto, abra SQL Editor e execute `supabase_schema.sql`.
3. Copie a Project URL e a chave pública (publishable/anon) para o ambiente de hospedagem.
4. Integre o frontend com Supabase Auth e substitua a persistência local/Claude por operações na tabela `public.studio_data`.
5. Teste com duas contas diferentes: cada uma deve criar dados e confirmar que não consegue consultar ou alterar os dados da outra.
6. Só depois desses testes publique como plataforma multiusuário.

## Regras de segurança

- Nunca exponha a chave `service_role` no HTML, JavaScript do navegador ou repositório.
- RLS deve permanecer habilitado.
- Não confie apenas em filtros de interface ou IDs enviados pelo navegador.
- A conta administrativa deve ter papel validado por regra confiável no banco/servidor; não basta comparar um e-mail no frontend.
- Pagamentos, assinaturas, cupons e ações administrativas precisam de validação no backend antes de serem considerados funcionais.

## Configuração pública (modelo)

Veja `.env.example`. Não preencha nem envie aqui senhas ou chaves secretas.
