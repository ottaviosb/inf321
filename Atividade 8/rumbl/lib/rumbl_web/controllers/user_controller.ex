# lib/rumbl_web/controllers/user_controller.ex
defmodule RumblWeb.UserController do
  use RumblWeb, :controller

  alias Rumbl.Accounts
  alias Rumbl.Accounts.User

  # Unidade 4.4: o slide protege index e show. Atividade 8: edit, update e delete também,
  # senão authorize_user/2 quebraria com current_user nil (visitante deslogado)
  plug :authenticate when action in [:index, :show, :edit, :update, :delete]
  # Atividade 8 (passo 04); delete (Atividade 7) também só na própria conta
  plug :authorize_user when action in [:edit, :update, :delete]

  def index(conn, _params) do
    users = Accounts.list_users()
    render(conn, :index, users: users)
  end

  def show(conn, %{"id" => id}) do
    user = Accounts.get_user(id)
    render(conn, :show, user: user)
  end

  # Unidade 4.4: o cadastro passa a usar o registration_changeset (com senha)
  def new(conn, _params) do
    changeset = Accounts.change_registration(%User{})
    render(conn, :new, changeset: changeset)
  end

  def create(conn, %{"user" => user_params}) do
    case Accounts.register_user(user_params) do
      {:ok, user} ->
        conn
        # Unidade 4.4: quem acabou de se cadastrar já fica logado
        |> RumblWeb.Auth.login(user)
        |> put_flash(:info, "#{user.name} created!")
        |> redirect(to: ~p"/users")

      {:error, %Ecto.Changeset{} = changeset} ->
        render(conn, :new, changeset: changeset)
    end
  end

  # Atividade 7: formulário de edição (get_user! dá 404 se o id não existir)
  def edit(conn, %{"id" => id}) do
    user = Accounts.get_user!(id)
    changeset = Accounts.change_user(user)
    render(conn, :edit, user: user, changeset: changeset)
  end

  # Atividade 7: PUT /users/:id, com o mesmo case do create/2
  def update(conn, %{"id" => id, "user" => user_params}) do
    user = Accounts.get_user!(id)

    case Accounts.update_user(user, user_params) do
      {:ok, user} ->
        conn
        |> put_flash(:info, "#{user.name} updated!")
        |> redirect(to: ~p"/users")

      {:error, %Ecto.Changeset{} = changeset} ->
        render(conn, :edit, user: user, changeset: changeset)
    end
  end

  # Atividade 7: DELETE /users/:id
  def delete(conn, %{"id" => id}) do
    user = Accounts.get_user!(id)
    {:ok, user} = Accounts.delete_user(user)

    conn
    |> put_flash(:info, "#{user.name} deleted!")
    |> redirect(to: ~p"/users")
  end

  # Unidade 4.4: plug de função; sem usuário logado, avisa, redireciona e para com halt()
  defp authenticate(conn, _opts) do
    if conn.assigns.current_user do
      conn
    else
      conn
      |> put_flash(:error, "You must be logged in to access that page")
      |> redirect(to: ~p"/")
      |> halt()
    end
  end

  # Atividade 8 (passos 02 e 03): só deixa passar se o :id da URL for o do usuário logado
  defp authorize_user(conn, _opts) do
    if conn.params["id"] == to_string(conn.assigns.current_user.id) do
      conn
    else
      conn
      |> put_flash(:error, "You cannot edit other users")
      |> redirect(to: ~p"/users")
      |> halt()
    end
  end
end
