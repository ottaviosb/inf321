# lib/rumbl_web/controllers/user_html.ex
defmodule RumblWeb.UserHTML do
  use RumblWeb, :html

  # Incorpora os templates de user_html/ (index, show, new, edit e o componente user)
  embed_templates "user_html/*"

  alias Rumbl.Accounts

  def first_name(%Accounts.User{name: name}) do
    name
    |> String.split(" ")
    |> Enum.at(0)
  end
end
