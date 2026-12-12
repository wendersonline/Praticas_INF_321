# Prática 8 — Autenticação e Sessões no Phoenix (Rumbl)

Prática da disciplina INF321 (UFV): cadastro com senha (hash Pbkdf2), login/logout com sessão e proteção de rotas com Plugs.

## Como executar

```bash
mix deps.get
mix ecto.reset      # recria o banco e cria usuários de exemplo (senha: temppass)
mix phx.server
```

Acesse http://localhost:4000 e faça login com `josevalim` / `temppass`.
