defmodule ZoltWeb.DashboardLive do
  use ZoltWeb, :live_view

  on_mount {ZoltWeb.LiveUserAuth, :live_user_required}

  @impl true
  def mount(_params, _session, socket) do
    accounts = Zolt.Ledger.list_accounts!(socket.assigns.current_user.id)

    {:ok, assign(socket, page_title: "Dashboard", current_page: :dashboard, accounts: accounts)}
  end
end
