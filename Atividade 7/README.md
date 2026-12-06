# Atividade 7 — Persistência e Validações de Usuários no Rumbl (Phoenix + Ecto)

Atividade Integradora Prática da Unidade 4.3 (Persistência de Dados e Validações com Phoenix & Ecto).
Evolui o projeto da Atividade 5. Antes da atividade, foi implementada a parte de usuários feita em aula
nas Unidades 4.2 e 4.3.

## Como rodar localmente

Requer Erlang, Elixir (≥ 1.17) e PostgreSQL com usuário/senha `postgres`/`postgres`
(veja `config/dev.exs`).

```bash
cd rumbl
mix setup        # deps.get + ecto.create + ecto.migrate + assets
mix phx.server
```

Acesse <http://localhost:4000/users> e <http://localhost:4000/users/new>.

O banco começa vazio. Cadastre usuários em `/users/new` ou, como no slide 12, pelo `iex -S mix`:
`Rumbl.Repo.insert(%Rumbl.Accounts.User{name: "José", username: "josevalim"})`.

Passos 04–06: no `iex -S mix`, `Rumbl.Accounts.change_user(%Rumbl.Accounts.User{}, %{name: "Test", username: "user@invalid!"})`
retorna o erro `has invalid format`; em `/users/new`, o username "jose valim" mostra essa mensagem abaixo do campo.
