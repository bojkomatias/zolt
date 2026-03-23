defmodule ZoltWeb.Transfer.TransferList do
  use ZoltWeb, :live_component

  def render(assigns) do
    ~H"""
    <div id={@id}>
      <%= if Enum.empty?(@transfers) do %>
        <div class="text-center pt-20">No transfers found.</div>
      <% else %>
        <ul>
          <li>
            <%= for transfer <- @transfers do %>
              <span>{transfer.name}</span>
            <% end %>
          </li>
        </ul>
      <% end %>
    </div>
    """
  end
end
