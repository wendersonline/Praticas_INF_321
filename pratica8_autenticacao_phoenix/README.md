# Prática 8 — Autenticação e Sessões no Phoenix (Rumbl)

Prática da disciplina INF321 (UFV): cadastro com senha (hash Pbkdf2), login/logout com sessão e proteção de rotas com Plugs.

## Como executar

```bash
mix deps.get
mix ecto.reset      # recria o banco e cria usuários de exemplo (senha: temppass)
mix phx.server
```

Acesse http://localhost:4000 e faça login com `josevalim` / `temppass`.

## Arquivos da prática

- `mix.exs`: dependência `:pbkdf2_elixir`
- `lib/rumbl/accounts/user.ex`: campos `password`/`password_hash` e `registration_changeset`
- `lib/rumbl/accounts.ex`: `register_user/1` e `authenticate_by_username_and_pass/2`
- `lib/rumbl_web/controllers/auth.ex`: plug de módulo (`login/2`, `logout/1`)
- `lib/rumbl_web/controllers/user_controller.ex`: plugs `authenticate` e `authorize_user`
- `lib/rumbl_web/controllers/session_controller.ex`: login e logout
- `lib/rumbl_web/router.ex`: plug `RumblWeb.Auth` e rotas `/sessions`
- `lib/rumbl_web/components/layouts.ex`: links de Register, Log in e Log out
