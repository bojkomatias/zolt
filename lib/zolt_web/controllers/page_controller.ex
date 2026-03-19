defmodule ZoltWeb.PageController do
  use ZoltWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
