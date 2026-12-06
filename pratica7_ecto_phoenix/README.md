# Prática 7 — Ecto, Validações e CRUD de Usuários (Rumbl)

Prática da disciplina INF321 (UFV): cadastro de usuários com PostgreSQL, validação com changesets, edição e remoção.

## Como executar

```bash
mix deps.get
mix ecto.create
mix ecto.migrate
mix run priv/repo/seeds.exs   # opcional: cria usuários de exemplo
mix phx.server
```

Acesse http://localhost:4000/users