defmodule ZoltWeb.Layouts do
  @moduledoc """
  This module holds layouts and related functionality
  used by your application.
  """
  use ZoltWeb, :html

  @nav_items [
    %{id: :dashboard, label: "Home", icon: "hero-home", path: "/dashboard"},
    %{id: :accounts, label: "Accounts", icon: "hero-credit-card", path: "/accounts"},
    %{id: :budgets, label: "Budgets", icon: "hero-chart-pie", path: "/budgets"}
  ]

  # Embed all files in layouts/* within this module.
  # The default root.html.heex file contains the HTML
  # skeleton of your application, namely HTML headers
  # and other static content.
  embed_templates "layouts/*"

  @doc """
  Renders your app layout.

  This function is typically invoked from every template,
  and it often contains your application menu, sidebar,
  or similar.

  ## Examples

      <Layouts.app flash={@flash}>
        <h1>Content</h1>
      </Layouts.app>

  """
  attr :flash, :map, required: true, doc: "the map of flash messages"

  attr :current_scope, :map,
    default: nil,
    doc: "the current [scope](https://hexdocs.pm/phoenix/scopes.html)"

  slot :inner_block, required: true

  def app(assigns) do
    ~H"""
    <header class="navbar px-4 sm:px-6 lg:px-8">
      <.theme_toggle />
    </header>

    <main class="px-4 py-20 sm:px-6 lg:px-8">
      <div class="mx-auto max-w-2xl space-y-4">
        {render_slot(@inner_block)}
      </div>
    </main>

    <.flash_group flash={@flash} />
    """
  end

  @doc """
  Full-height sidebar layout for authenticated pages.

  ## Examples

      <Layouts.app_sidebar flash={@flash} current_user={@current_user} current_page={:dashboard}>
        <h1>Content</h1>
      </Layouts.app_sidebar>

  """
  attr :flash, :map, required: true
  attr :current_user, :map, default: nil
  attr :current_page, :atom, default: nil
  slot :inner_block, required: true

  def app_sidebar(assigns) do
    assigns = assign(assigns, :nav_items, @nav_items)

    ~H"""
    <div class="flex h-screen overflow-hidden bg-background">
      <%!-- ── Desktop sidebar ──────────────────────────────────────────── --%>
      <aside class="hidden lg:flex w-60 shrink-0 flex-col border-r border-border bg-sidebar">
        <.sidebar_contents
          current_user={@current_user}
          current_page={@current_page}
          nav_items={@nav_items}
        />
      </aside>

      <%!-- ── Mobile drawer backdrop ───────────────────────────────────── --%>
      <div
        id="mobile-sidebar-backdrop"
        class="fixed inset-0 z-20 bg-background/80 backdrop-blur-sm lg:hidden hidden"
        phx-click={
          JS.hide(to: "#mobile-sidebar-backdrop")
          |> JS.hide(to: "#mobile-sidebar")
        }
      />

      <%!-- ── Mobile drawer ──────────────────────────────────────────────── --%>
      <aside
        id="mobile-sidebar"
        class="fixed inset-y-0 left-0 z-30 flex w-72 flex-col border-r border-border bg-sidebar lg:hidden hidden"
      >
        <.sidebar_contents
          current_user={@current_user}
          current_page={@current_page}
          nav_items={@nav_items}
          on_close={
            JS.hide(to: "#mobile-sidebar-backdrop")
            |> JS.hide(to: "#mobile-sidebar")
          }
        />
      </aside>

      <%!-- ── Main area ──────────────────────────────────────────────────── --%>
      <div class="flex min-w-0 flex-1 flex-col overflow-hidden">
        <%!-- Mobile top bar --%>
        <header class="flex h-14 shrink-0 items-center justify-between border-b border-border bg-background px-4 lg:hidden">
          <button
            class="rounded-md p-1.5 text-muted-foreground hover:text-foreground transition-colors"
            phx-click={
              JS.show(to: "#mobile-sidebar-backdrop")
              |> JS.show(to: "#mobile-sidebar")
            }
            aria-label="Open menu"
          >
            <.icon name="hero-bars-3" class="size-5" />
          </button>

          <.theme_toggle />
        </header>

        <%!-- Page content --%>
        <main class="flex-1 overflow-y-auto p-6 lg:p-8">
          {render_slot(@inner_block)}
        </main>
      </div>
    </div>

    <.flash_group flash={@flash} />
    """
  end

  attr :current_user, :map, default: nil
  attr :current_page, :atom, default: nil
  attr :nav_items, :list, default: []
  attr :on_close, :any, default: nil

  defp sidebar_contents(assigns) do
    ~H"""
    <.sidebar>
      <%!-- Header: user info --%>
      <.sidebar_header>
        <div class="flex items-center gap-3 px-2 py-1">
          <div class="min-w-0 flex-1">
            <p class="truncate text-sm font-medium text-sidebar-foreground">
              {if @current_user, do: @current_user.full_name || @current_user.email, else: ""}
            </p>
            <p
              :if={@current_user && @current_user.full_name}
              class="truncate text-xs text-muted-foreground"
            >
              {@current_user.email}
            </p>
          </div>
          <button
            :if={@on_close}
            phx-click={@on_close}
            class="shrink-0 rounded-md p-1 text-muted-foreground hover:text-foreground transition-colors"
            aria-label="Close menu"
          >
            <.icon name="hero-x-mark" class="size-4" />
          </button>
        </div>
      </.sidebar_header>

      <%!-- Body: primary nav --%>
      <.sidebar_body>
        <.sidebar_section>
          <.sidebar_item
            :for={item <- @nav_items}
            navigate={item.path}
            current={@current_page == item.id}
          >
            <.icon name={item.icon} class="size-4 shrink-0 text-muted-foreground" />
            <.sidebar_label>{item.label}</.sidebar_label>
          </.sidebar_item>
        </.sidebar_section>
      </.sidebar_body>

      <%!-- Footer: settings, sign out, theme toggle --%>
      <.sidebar_footer>
        <.sidebar_section>
          <.sidebar_item navigate={~p"/settings"} current={@current_page == :settings}>
            <.icon name="hero-cog-6-tooth" class="size-4 shrink-0 text-muted-foreground" />
            <.sidebar_label>Settings</.sidebar_label>
          </.sidebar_item>

          <.sidebar_item href={~p"/sign-out"} method="delete">
            <.icon
              name="hero-arrow-right-on-rectangle"
              class="size-4 shrink-0 text-muted-foreground"
            />
            <.sidebar_label>Sign out</.sidebar_label>
          </.sidebar_item>
        </.sidebar_section>
      </.sidebar_footer>
    </.sidebar>
    """
  end

  @doc """
  Shows the flash group with standard titles and content.

  ## Examples

      <.flash_group flash={@flash} />
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :id, :string, default: "flash-group", doc: "the optional id of flash container"

  def flash_group(assigns) do
    ~H"""
    <div id={@id} aria-live="polite">
      <.flash kind={:info} flash={@flash} />
      <.flash kind={:error} flash={@flash} />

      <.flash
        id="client-error"
        kind={:error}
        title={gettext("We can't find the internet")}
        phx-disconnected={show(".phx-client-error #client-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#client-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>

      <.flash
        id="server-error"
        kind={:error}
        title={gettext("Something went wrong!")}
        phx-disconnected={show(".phx-server-error #server-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#server-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>
    </div>
    """
  end

  @doc """
  Provides dark vs light theme toggle based on themes defined in app.css.

  See <head> in root.html.heex which applies the theme before page load.
  """
  def theme_toggle(assigns) do
    ~H"""
    <div class="relative size-8">
      <%!-- System (no data-theme) → click to go light --%>
      <button
        class="absolute inset-0 flex items-center justify-center cursor-pointer text-muted-foreground hover:text-foreground transition-colors [[data-theme=light]_&]:hidden dark:hidden"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="light"
        aria-label="Switch to light mode"
      >
        <.icon name="hero-computer-desktop" class="size-4" />
      </button>

      <%!-- Light → click to go dark --%>
      <button
        class="absolute inset-0 flex items-center justify-center cursor-pointer text-muted-foreground hover:text-foreground transition-colors hidden [[data-theme=light]_&]:flex dark:hidden"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="dark"
        aria-label="Switch to dark mode"
      >
        <.icon name="hero-light-bulb-solid" class="size-4" />
      </button>

      <%!-- Dark → click to go system --%>
      <button
        class="absolute inset-0 flex items-center justify-center cursor-pointer text-muted-foreground hover:text-foreground transition-colors hidden dark:flex"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="system"
        aria-label="Switch to system theme"
      >
        <.icon name="hero-light-bulb" class="size-4" />
      </button>
    </div>
    """
  end
end
