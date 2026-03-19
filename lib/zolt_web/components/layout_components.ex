defmodule ZoltWeb.LayoutComponents do
  @moduledoc """
  Layout UI components ported from the JSX reference library.

  Includes: Sidebar, Navbar, Avatar, and related helpers.
  """
  use Phoenix.Component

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
        "flex flex-col border-b border-border p-4",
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
        "flex flex-col border-t border-border p-4",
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
    <h3 class={["mb-1 px-2 text-xs/6 font-medium text-text-muted", @class]} {@rest}>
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
        class="absolute inset-y-2 -left-4 w-0.5 rounded-full bg-text"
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
      "text-base/6 font-medium text-text sm:py-2 sm:text-sm/5",
      "hover:bg-bg-subtle",
      "active:bg-bg-subtle",
      "data-[current]:font-semibold",
      "dark:hover:bg-surface-raised dark:active:bg-surface-raised",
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
    <div aria-hidden="true" class={["h-6 w-px bg-border-strong", @class]} {@rest} />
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
        class="absolute inset-x-2 -bottom-2.5 h-0.5 rounded-full bg-text"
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
      "text-base/6 font-medium text-text sm:text-sm/5",
      "hover:bg-bg-subtle",
      "active:bg-bg-subtle",
      "dark:hover:bg-surface-raised dark:active:bg-surface-raised",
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
        if(@square, do: "rounded-[--avatar-radius] *:rounded-[--avatar-radius]", else: "rounded-full *:rounded-full"),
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
        "relative inline-grid focus:outline-none focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-accent",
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
        "relative inline-grid focus:outline-none focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-accent",
        @class
      ]}
      {@rest}
    >
      <.avatar src={@src} initials={@initials} alt={@alt} square={@square} />
    </button>
    """
  end
end
