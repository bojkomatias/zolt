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
      <div class="space-y-6">
        <div class="flex items-center justify-between">
          <div>
            <h1 class="text-2xl font-bold">Users</h1>
            <p class="text-base-content/60 text-sm mt-1">
              {length(@users)} registered {if length(@users) == 1, do: "user", else: "users"}
            </p>
          </div>
        </div>

        <div class="card bg-base-100 border border-base-300 overflow-hidden">
          <div class="overflow-x-auto">
            <table class="table table-zebra w-full">
              <thead>
                <tr>
                  <th>Name</th>
                  <th>Email</th>
                  <th>Currency</th>
                  <th>Timezone</th>
                  <th>Joined</th>
                </tr>
              </thead>
              <tbody>
                <tr :for={user <- @users}>
                  <td class="font-medium">{user.full_name || "—"}</td>
                  <td class="text-base-content/70">{user.email}</td>
                  <td>
                    <span class="badge badge-ghost badge-sm font-mono">
                      {user.default_currency}
                    </span>
                  </td>
                  <td class="text-base-content/70 text-sm">{user.timezone}</td>
                  <td class="text-base-content/70 text-sm">
                    {Calendar.strftime(user.inserted_at, "%b %d, %Y")}
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
