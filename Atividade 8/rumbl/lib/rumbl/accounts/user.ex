# lib/rumbl/accounts/user.ex
defmodule Rumbl.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  # Unidade 4.3: o schema "users" substitui o defstruct da Unidade 4.2
  schema "users" do
    field :name, :string
    field :username, :string
    # Unidade 4.4: password só existe na struct; password_hash é a coluna da tabela
    field :password, :string, virtual: true
    field :password_hash, :string
    timestamps()
  end

  def changeset(user, attrs) do
    user
    |> cast(attrs, [:name, :username])
    |> validate_required([:name, :username])
    |> validate_length(:username, min: 1, max: 20)
    # Atividade 7: username só com letras, números e underline
    |> validate_format(:username, ~r/^[a-zA-Z0-9_]+$/)
  end

  # Unidade 4.4: changeset do cadastro, com a senha
  def registration_changeset(user, params) do
    user
    |> changeset(params)
    |> cast(params, [:password])
    |> validate_required([:password])
    |> validate_length(:password, min: 6, max: 100)
    |> put_pass_hash()
  end

  # Só calcula o hash (lento) se o changeset ainda for válido
  defp put_pass_hash(changeset) do
    case changeset do
      %Ecto.Changeset{valid?: true, changes: %{password: pass}} ->
        put_change(changeset, :password_hash, Pbkdf2.hash_pwd_salt(pass))

      _ ->
        changeset
    end
  end
end
