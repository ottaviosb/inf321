# Atividade 8 — Autenticação e Autorização de Usuários no Rumbl (Phoenix)

Atividade Integradora Prática da Unidade 4.4 (Segurança, Autenticação e Gerenciamento de Sessões).
Evolui o projeto da Atividade 7. Antes da atividade, foi implementada a parte de autenticação feita em aula
na Unidade 4.4: senha com hash (Pbkdf2), plug `RumblWeb.Auth`, login/logout por sessão e links de conta no layout.

## Como rodar localmente

Requer Erlang, Elixir (≥ 1.17) e PostgreSQL com usuário/senha `postgres`/`postgres`
(veja `config/dev.exs`).

```bash
cd rumbl
mix setup        # deps.get + ecto.create + ecto.migrate + assets
mix phx.server
```

Acesse <http://localhost:4000/>, cadastre-se em <http://localhost:4000/users/new> ou entre em
<http://localhost:4000/sessions/new>.

Usuários cadastrados antes desta unidade não têm senha. Como no slide 20, dê a eles a senha `temppass` pelo `iex -S mix`:

```elixir
alias Rumbl.Repo
alias Rumbl.Accounts.User
for u <- Repo.all(User), do: Repo.update!(User.registration_changeset(u, %{password: "temppass"}))
```

Passos 05–07: faça login com um usuário e acesse `/users/ID/edit` com o ID de outro usuário. O sistema
redireciona para `/users` com a mensagem "You cannot edit other users". A edição da própria conta continua funcionando.
