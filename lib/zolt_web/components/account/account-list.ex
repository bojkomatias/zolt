defmodule ZoltWeb.Account.AccountList do
  use ZoltWeb, :live_component

  def render(assigns) do
    ~H"""
    <div id={@id}>
      <%= if Enum.empty?(@accounts) do %>
        <div class="text-center pt-20">No accounts found.</div>
      <% else %>
        <ul>
          <li>
            <%= for account <- @accounts do %>
              <span>{account.name}</span>
            <% end %>
          </li>
        </ul>
      <% end %>
    </div>
    """
  end
end
