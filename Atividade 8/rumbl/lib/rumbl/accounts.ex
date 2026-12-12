# lib/rumbl/accounts.ex
defmodule Rumbl.Accounts do
  @moduledoc """
  The Accounts context.
  """

  # Unidade 4.3: a lista em memória da Unidade 4.2 virou chamadas ao Repo (PostgreSQL)
  alias Rumbl.Repo
  alias Rumbl.Accounts.User

  def get_user(id), do: Repo.get(User, id)
  def get_user!(id), do: Repo.get!(User, id)
  def get_user_by(params), do: Repo.get_by(User, params)
  def list_users, do: Repo.all(User)

  def change_user(%User{} = user, attrs \\ %{}) do
    User.changeset(user, attrs)
  end

  def create_user(attrs \\ %{}) do
    %User{}
    |> User.changeset(attrs)
    |> Repo.insert()
  end

  # Unidade 4.4: cadastro com senha (registration_changeset)
  def change_registration(%User{} = user, params \\ %{}) do
    User.registration_changeset(user, params)
  end

  def register_user(attrs \\ %{}) do
    %User{}
    |> User.registration_changeset(attrs)
    |> Repo.insert()
  end

  # Unidade 4.4: confere a senha com o hash salvo; no_user_verify evita o timing attack
  def authenticate_by_username_and_pass(username, given_pass) do
    user = get_user_by(username: username)

    cond do
      user && Pbkdf2.verify_pass(given_pass, user.password_hash) ->
        {:ok, user}

      user ->
        {:error, :unauthorized}

      true ->
        Pbkdf2.no_user_verify()
        {:error, :not_found}
    end
  end

  # Atividade 7: UPDATE no banco, com o mesmo changeset do cadastro
  def update_user(%User{} = user, attrs) do
    user
    |> User.changeset(attrs)
    |> Repo.update()
  end

  # Atividade 7: DELETE no banco
  def delete_user(%User{} = user) do
    Repo.delete(user)
  end
end
