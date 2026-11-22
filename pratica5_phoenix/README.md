# Prática 5

Saudação em português ou inglês a partir da URL, feita com Phoenix.

## Rodar

```bash
mix setup
mix ecto.create
mix phx.server
```

## Testar

* http://localhost:4000/saudacao/pt/name → Olá, (name)!
* http://localhost:4000/saudacao/en/name → Hello, (name)!

Outros idiomas retornam erro 400.