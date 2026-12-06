# lib/rumbl/accounts/user.ex
defmodule Rumbl.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  # Unidade 4.3: o schema "users" substitui o defstruct da Unidade 4.2
  schema "users" do
    field :name, :string
    field :username, :string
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
end
