defmodule RumblWeb.PageController do
  use RumblWeb, :controller

  # Unidade 4.4: repassa o usuário logado para o layout (Layouts.app)
  def home(conn, _params) do
    render(conn, :home, current_user: conn.assigns.current_user)
  end
end
