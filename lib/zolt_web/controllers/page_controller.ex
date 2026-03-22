defmodule ZoltWeb.PageController do
  use ZoltWeb, :controller

  def home(conn, _params) do
    oauth2_strategies =
      Zolt.Accounts.User
      |> AshAuthentication.Info.authentication_strategies()
      |> Enum.filter(&match?(%AshAuthentication.Strategy.OAuth2{}, &1))

    conn
    |> put_layout(html: false)
    |> render(:home, oauth2_strategies: oauth2_strategies)
  end
end
