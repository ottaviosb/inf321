# lib/rumbl_web/controllers/auth.ex
# Unidade 4.4: plug de módulo que carrega o usuário da sessão em conn.assigns.current_user
defmodule RumblWeb.Auth do
  import Plug.Conn
  alias Rumbl.Accounts

  def init(opts), do: opts

  def call(conn, _opts) do
    user_id = get_session(conn, :user_id)
    user = user_id && Accounts.get_user(user_id)
    assign(conn, :current_user, user)
  end

  def login(conn, user) do
    conn
    |> assign(:current_user, user)
    |> put_session(:user_id, user.id)
    # Novo ID de sessão após o login (contra fixação de sessão)
    |> configure_session(renew: true)
  end

  def logout(conn) do
    configure_session(conn, drop: true)
  end
end
