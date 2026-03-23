defmodule ZoltWeb.DashboardLive do
  use ZoltWeb, :live_view

  on_mount {ZoltWeb.LiveUserAuth, :live_user_required}

  @impl true
  def mount(_params, _session, socket) do
    accounts = Zolt.Ledger.list_accounts!(socket.assigns.current_user.id, load: [:balances])
    transfers = Zolt.Ledger.list_transfers_for_user!(socket.assigns.current_user.id)

    {:ok,
     assign(socket,
       page_title: "Dashboard",
       current_page: :dashboard,
       accounts: accounts,
       transfers: transfers
     )}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app_sidebar current_user={@current_user} current_page={@current_page} flash={@flash}>
      <div class="flex gap-4 h-[calc(100vh-6rem)]">
        <div class="flex-1 max-w-xs border rounded-md h-full">
          <.live_component
            module={ZoltWeb.Account.AccountList}
            id="account-list"
            accounts={@accounts}
          />
        </div>
        <div class="flex-1 grid gap-4 grid-cols-2 h-full">
          <div class="col-span-2 border rounded-md">
            <%!-- Balances information --%>
          </div>
          <div class="border rounded-md">
            <.live_component
              module={ZoltWeb.Transfer.TransferList}
              id="transfer-list"
              transfers={@transfers}
            />
          </div>
          <div class="border rounded-md"></div>
        </div>
      </div>
    </Layouts.app_sidebar>
    """
  end
end
