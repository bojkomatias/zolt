defmodule ZoltWeb.HomeLive do
  use ZoltWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    if socket.assigns[:current_user] do
      {:ok, push_navigate(socket, to: ~p"/users")}
    else
      {:ok, socket, layout: false}
    end
  end

  @impl true
  def handle_params(_params, _uri, socket) do
    {:noreply, assign(socket, :live_action, :sign_in)}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="relative min-h-screen overflow-hidden bg-background">
      <%!-- Dot-grid texture --%>
      <div class="dot-grid pointer-events-none absolute inset-0 opacity-50" />

      <%!-- Radial glow centred behind the auth card on large screens --%>
      <div
        class="pointer-events-none absolute inset-0 hidden lg:block"
        style="background: radial-gradient(ellipse 55% 70% at 72% 50%, var(--muted) 0%, transparent 75%)"
      />

      <%!-- Top bar --%>
      <header class="relative z-10 flex items-center justify-between px-6 py-5 sm:px-10">
        <span class="tracking-tighter text-foreground select-none">
          zolt
        </span>
        <ZoltWeb.Layouts.theme_toggle />
      </header>

      <%!-- Main content — hero left, auth card right --%>
      <main class="relative z-10 flex min-h-[calc(100vh-72px)] flex-col items-center justify-center gap-14 px-6 py-12 sm:px-10 lg:flex-row lg:items-center lg:justify-between lg:gap-8 lg:px-16 xl:px-24">
        <%!-- Hero copy --%>
        <div class="w-full max-w-lg lg:max-w-xl xl:max-w-2xl">
          <p class="mb-5 text-[11px] font-semibold uppercase tracking-[0.25em] text-muted-foreground">
            Personal finance ledger
          </p>

          <h1 class="mb-6 text-4xl font-bold leading-[1.1] tracking-tighter font-heading text-foreground sm:text-5xl xl:text-6xl">
            Every cent,<br />accounted for.
          </h1>

          <p class="mb-10 max-w-md text-base leading-relaxed text-muted-foreground sm:text-lg">
            Track income, expenses and transfers across currencies,
            time zones and accounts — with a clean ledger that never lies.
          </p>

          <ul class="space-y-3">
            <li class="flex items-center gap-3 text-sm text-muted-foreground">
              <span class="size-1.5 shrink-0 rounded-full bg-foreground" />
              Multi-currency with real-time conversion
            </li>
            <li class="flex items-center gap-3 text-sm text-muted-foreground">
              <span class="size-1.5 shrink-0 rounded-full bg-foreground" />
              Double-entry accounting, zero blind spots
            </li>
            <li class="flex items-center gap-3 text-sm text-muted-foreground">
              <span class="size-1.5 shrink-0 rounded-full bg-foreground" />
              Immutable audit trail for every transfer
            </li>
          </ul>
        </div>

        <%!-- Auth card --%>
        <div class="w-full max-w-sm shrink-0">
          <div class="rounded-2xl border border-border bg-card p-8 shadow-2xl shadow-black/5 dark:shadow-black/40">
            <div class="mb-7">
              <h2 class="text-base font-semibold text-foreground">Get started</h2>
              <p class="mt-1 text-sm text-muted-foreground">
                Sign in or create your account
              </p>
            </div>

            <.live_component
              module={AshAuthentication.Phoenix.Components.SignIn}
              id="home-sign-in"
              overrides={[ZoltWeb.AuthOverrides, AshAuthentication.Phoenix.Overrides.Default]}
              live_action={@live_action}
              path={~p"/sign-in"}
              auth_routes_prefix="/auth"
            />
          </div>

          <p class="mt-5 text-center text-xs text-muted-foreground">
            By continuing you agree to our
            <a
              href="#"
              class="underline decoration-muted-foreground/40 underline-offset-2 hover:text-foreground transition-colors"
            >
              Terms
            </a>
            and <a
              href="#"
              class="underline decoration-muted-foreground/40 underline-offset-2 hover:text-foreground transition-colors"
            >
              Privacy Policy
            </a>.
          </p>
        </div>
      </main>
    </div>

    <%!-- Flash notices --%>
    <div id="flash-group" aria-live="polite">
      <.flash kind={:info} flash={@flash} />
      <.flash kind={:error} flash={@flash} />
      <.flash
        id="client-error"
        kind={:error}
        title="We can't find the internet"
        phx-disconnected={show(".phx-client-error #client-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#client-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        Attempting to reconnect
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>
      <.flash
        id="server-error"
        kind={:error}
        title="Something went wrong!"
        phx-disconnected={show(".phx-server-error #server-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#server-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        Attempting to reconnect
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>
    </div>
    """
  end
end
