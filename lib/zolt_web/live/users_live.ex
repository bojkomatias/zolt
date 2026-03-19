defmodule ZoltWeb.UsersLive do
  use ZoltWeb, :live_view

  alias Zolt.Accounts.User

  @impl true
  def mount(_params, _session, socket) do
    users = Ash.read!(User, domain: Zolt.Accounts)
    {:ok, assign(socket, users: users, page_title: "Users")}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Users
        <:subtitle>
          {length(@users)} registered {if length(@users) == 1, do: "user", else: "users"}
        </:subtitle>
      </.header>

      <.table id="users" rows={@users}>
        <:col :let={user} label="Name">
          <span class="font-medium text-text">{user.full_name || "—"}</span>
        </:col>
        <:col :let={user} label="Email">
          <span class="text-text-muted">{user.email}</span>
        </:col>
        <:col :let={user} label="Currency">
          <span class="font-mono text-xs bg-bg-subtle border border-border rounded px-1.5 py-0.5">
            {user.default_currency}
          </span>
        </:col>
        <:col :let={user} label="Timezone">
          <span class="text-text-muted">{user.timezone}</span>
        </:col>
        <:col :let={user} label="Joined">
          <span class="text-text-muted">{Calendar.strftime(user.inserted_at, "%b %d, %Y")}</span>
        </:col>
      </.table>
    </Layouts.app>
    """
  end
end
