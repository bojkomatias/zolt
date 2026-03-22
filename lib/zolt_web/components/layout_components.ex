defmodule ZoltWeb.LayoutComponents do
  @moduledoc """
  Layout UI components ported from the JSX reference library.

  Includes: Sidebar, Navbar, Avatar, and related helpers.
  """
  use Phoenix.Component
  import ZoltWeb.CoreComponents
  alias Phoenix.LiveView.JS

  # ── Sidebar ───────────────────────────────────────────────────────────────

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def sidebar(assigns) do
    ~H"""
    <nav class={["flex h-full min-h-0 flex-col", @class]} {@rest}>
      {render_slot(@inner_block)}
    </nav>
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def sidebar_header(assigns) do
    ~H"""
    <div
      class={[
        "flex flex-col py-6 px-4",
        "[&>[data-slot=section]+[data-slot=section]]:mt-2.5",
        @class
      ]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def sidebar_body(assigns) do
    ~H"""
    <div
      class={[
        "flex flex-1 flex-col overflow-y-auto p-4",
        "[&>[data-slot=section]+[data-slot=section]]:mt-8",
        @class
      ]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def sidebar_footer(assigns) do
    ~H"""
    <div
      class={[
        "flex flex-col p-4",
        "[&>[data-slot=section]+[data-slot=section]]:mt-2.5",
        @class
      ]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def sidebar_section(assigns) do
    ~H"""
    <div data-slot="section" class={["flex flex-col gap-0.5", @class]} {@rest}>
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global

  def sidebar_divider(assigns) do
    ~H"""
    <hr class={["my-4 border-t border-border lg:-mx-4", @class]} {@rest} />
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global

  def sidebar_spacer(assigns) do
    ~H"""
    <div aria-hidden="true" class={["mt-8 flex-1", @class]} {@rest} />
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def sidebar_heading(assigns) do
    ~H"""
    <h3 class={["mb-1 px-2 text-xs/6 font-medium text-muted-foreground", @class]} {@rest}>
      {render_slot(@inner_block)}
    </h3>
    """
  end

  attr :current, :boolean, default: false
  attr :class, :string, default: nil
  attr :rest, :global, include: ~w(href navigate patch method)
  slot :inner_block, required: true

  def sidebar_item(assigns) do
    ~H"""
    <span class={["relative", @class]}>
      <%!-- Active indicator bar --%>
      <span
        :if={@current}
        class="absolute inset-y-2 -left-4 w-0.5 rounded-full bg-foreground"
      />
      <.link
        :if={@rest[:href] || @rest[:navigate] || @rest[:patch]}
        data-current={@current && "true"}
        class={sidebar_item_classes()}
        {@rest}
      >
        {render_slot(@inner_block)}
      </.link>
      <button
        :if={!(@rest[:href] || @rest[:navigate] || @rest[:patch])}
        data-current={@current && "true"}
        class={sidebar_item_classes()}
        {@rest}
      >
        {render_slot(@inner_block)}
      </button>
    </span>
    """
  end

  defp sidebar_item_classes do
    [
      "flex w-full items-center gap-3 rounded-lg px-2 py-2.5 text-left",
      "text-base/6 font-medium text-sidebar-foreground sm:py-2 sm:text-sm/5",
      "hover:bg-muted active:bg-muted",
      "data-[current]:font-semibold"
    ]
  end

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def sidebar_label(assigns) do
    ~H"""
    <span class={["truncate", @class]} {@rest}>
      {render_slot(@inner_block)}
    </span>
    """
  end

  # ── Navbar ────────────────────────────────────────────────────────────────

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def navbar(assigns) do
    ~H"""
    <nav class={["flex flex-1 items-center gap-4 py-2.5", @class]} {@rest}>
      {render_slot(@inner_block)}
    </nav>
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global

  def navbar_divider(assigns) do
    ~H"""
    <div aria-hidden="true" class={["h-6 w-px bg-border", @class]} {@rest} />
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def navbar_section(assigns) do
    ~H"""
    <div class={["flex items-center gap-3", @class]} {@rest}>
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global

  def navbar_spacer(assigns) do
    ~H"""
    <div aria-hidden="true" class={["-ml-4 flex-1", @class]} {@rest} />
    """
  end

  attr :current, :boolean, default: false
  attr :class, :string, default: nil
  attr :rest, :global, include: ~w(href navigate patch method)
  slot :inner_block, required: true

  def navbar_item(assigns) do
    ~H"""
    <span class={["relative", @class]}>
      <%!-- Active indicator bar --%>
      <span
        :if={@current}
        class="absolute inset-x-2 -bottom-2.5 h-0.5 rounded-full bg-foreground"
      />
      <.link
        :if={@rest[:href] || @rest[:navigate] || @rest[:patch]}
        data-current={@current && "true"}
        class={navbar_item_classes()}
        {@rest}
      >
        {render_slot(@inner_block)}
      </.link>
      <button
        :if={!(@rest[:href] || @rest[:navigate] || @rest[:patch])}
        data-current={@current && "true"}
        class={navbar_item_classes()}
        {@rest}
      >
        {render_slot(@inner_block)}
      </button>
    </span>
    """
  end

  defp navbar_item_classes do
    [
      "relative flex min-w-0 items-center gap-3 rounded-lg p-2 text-left",
      "text-base/6 font-medium text-foreground sm:text-sm/5",
      "hover:bg-muted active:bg-muted"
    ]
  end

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def navbar_label(assigns) do
    ~H"""
    <span class={["truncate", @class]} {@rest}>
      {render_slot(@inner_block)}
    </span>
    """
  end

  # ── Avatar ────────────────────────────────────────────────────────────────

  attr :src, :string, default: nil
  attr :initials, :string, default: nil
  attr :alt, :string, default: ""
  attr :square, :boolean, default: false
  attr :class, :string, default: nil
  attr :rest, :global

  def avatar(assigns) do
    ~H"""
    <span
      data-slot="avatar"
      class={[
        "inline-grid shrink-0 align-middle [--avatar-radius:20%] [--ring-opacity:20%]",
        "*:col-start-1 *:row-start-1",
        "outline -outline-offset-1 outline-black/[--ring-opacity] dark:outline-white/[--ring-opacity]",
        if(@square,
          do: "rounded-[--avatar-radius] *:rounded-[--avatar-radius]",
          else: "rounded-full *:rounded-full"
        ),
        @class
      ]}
      {@rest}
    >
      <%!-- Initials --%>
      <svg
        :if={@initials}
        class="size-full fill-current p-[5%] text-[48px] font-medium uppercase select-none"
        viewBox="0 0 100 100"
        aria-hidden={if @alt == "", do: "true", else: nil}
      >
        <title :if={@alt != ""}>{@alt}</title>
        <text
          x="50%"
          y="50%"
          alignment-baseline="middle"
          dominant-baseline="middle"
          text-anchor="middle"
          dy=".125em"
        >
          {@initials}
        </text>
      </svg>
      <%!-- Image --%>
      <img :if={@src} class="size-full" src={@src} alt={@alt} />
    </span>
    """
  end

  attr :src, :string, default: nil
  attr :initials, :string, default: nil
  attr :alt, :string, default: ""
  attr :square, :boolean, default: false
  attr :class, :string, default: nil
  attr :rest, :global, include: ~w(href navigate patch method)

  def avatar_button(assigns) do
    ~H"""
    <.link
      :if={@rest[:href] || @rest[:navigate] || @rest[:patch]}
      class={[
        if(@square, do: "rounded-[20%]", else: "rounded-full"),
        "relative inline-grid focus:outline-none focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring",
        @class
      ]}
      {@rest}
    >
      <.avatar src={@src} initials={@initials} alt={@alt} square={@square} />
    </.link>
    <button
      :if={!(@rest[:href] || @rest[:navigate] || @rest[:patch])}
      class={[
        if(@square, do: "rounded-[20%]", else: "rounded-full"),
        "relative inline-grid focus:outline-none focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring",
        @class
      ]}
      {@rest}
    >
      <.avatar src={@src} initials={@initials} alt={@alt} square={@square} />
    </button>
    """
  end

  # ── User Dropdown ─────────────────────────────────────────────────────────

  attr :id, :string, default: "user-dropdown"
  attr :current_user, :map, required: true

  slot :items do
    attr :label, :string, required: true
    attr :icon, :string, required: true
    attr :navigate, :string, required: true
  end

  def user_dropdown(assigns) do
    ~H"""
    <%!-- Backdrop — closes dropdown on outside click --%>
    <div
      id={"#{@id}-backdrop"}
      class="fixed inset-0 z-40 hidden"
      phx-click={JS.hide(to: "##{@id}-backdrop") |> JS.hide(to: "##{@id}-menu")}
    />

    <div class="relative z-50 max-w-xs w-full">
      <%!-- Trigger --%>
      <button
        id={"#{@id}-trigger"}
        phx-click={JS.show(to: "##{@id}-backdrop") |> JS.toggle(to: "##{@id}-menu")}
        class={[
          "flex w-full items-center gap-3 rounded-lg px-3 py-2 text-left",
          "hover:bg-muted active:bg-muted transition-colors",
          "focus:outline-none focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring bg-popover"
        ]}
      >
        <div class="min-w-0 flex-1">
          <p class="truncate text-sm font-medium leading-tight text-foreground">
            {@current_user.full_name || @current_user.email}
          </p>
          <p
            :if={@current_user.full_name}
            class="truncate text-xs leading-tight text-muted-foreground"
          >
            {@current_user.email}
          </p>
        </div>

        <.icon name="hero-chevron-up-down" class="size-4 shrink-0 text-muted-foreground" />
      </button>

      <%!-- Dropdown menu --%>
      <div
        id={"#{@id}-menu"}
        class={[
          "absolute top-[calc(100%+6px)] left-0 z-50 hidden",
          "w-full min-w-52 rounded-lg border border-border bg-popover",
          "shadow-xl shadow-black/5 dark:shadow-black/30"
        ]}
      >
        <%!-- Nav items --%>
        <div :if={@items != []} class="p-1">
          <.link
            :for={item <- @items}
            navigate={item.navigate}
            phx-click={JS.hide(to: "##{@id}-backdrop") |> JS.hide(to: "##{@id}-menu")}
            class={[
              "flex items-center gap-2.5 rounded-md px-3 py-2",
              "text-sm text-foreground",
              "hover:bg-muted transition-colors"
            ]}
          >
            <.icon name={item.icon} class="size-4 shrink-0 text-muted-foreground" />
            {item.label}
          </.link>
        </div>

        <div :if={@items != []} class="border-t border-border" />

        <%!-- Sign out — always last, always GET /sign-out --%>
        <div class="p-1">
          <.link
            href="/sign-out"
            class={[
              "flex items-center gap-2.5 rounded-md px-3 py-2",
              "text-sm text-foreground",
              "hover:bg-muted transition-colors"
            ]}
          >
            <.icon name="hero-arrow-right-on-rectangle" class="size-4 shrink-0 text-muted-foreground" />
            Sign out
          </.link>
        </div>
      </div>
    </div>
    """
  end
end
