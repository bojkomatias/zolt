defmodule ZoltWeb.AuthOverrides do
  use AshAuthentication.Phoenix.Overrides

  alias AshAuthentication.Phoenix.{
    Components,
    MagicSignInLive,
    SignInLive
  }

  # ── Page-level live views ──────────────────────────────────────────────────

  override SignInLive do
    set :root_class, "grid min-h-screen place-items-center bg-background"
    set :sign_in_id, "sign-in"
  end

  override MagicSignInLive do
    set :root_class, "grid min-h-screen place-items-center bg-background"
  end

  # ── SignIn container ───────────────────────────────────────────────────────

  override Components.SignIn do
    set :root_class, "w-full"
    set :strategy_class, "w-full"
    set :show_banner, false
    set :strategy_display_order, :links_first

    set :authentication_error_container_class,
        "mt-3 rounded-lg border border-destructive/40 bg-destructive/5 px-4 py-3"

    set :authentication_error_text_class, "text-sm text-destructive"
  end

  # ── Banner (hidden) ────────────────────────────────────────────────────────

  override Components.Banner do
    set :root_class, "hidden"
  end

  # ── Horizontal rule ("or") ─────────────────────────────────────────────────

  override Components.HorizontalRule do
    set :root_class, "relative my-5"
    set :hr_outer_class, "absolute inset-0 flex items-center"
    set :hr_inner_class, "w-full border-t border-border"
    set :text_outer_class, "relative flex justify-center"

    set :text_inner_class,
        "bg-card px-3 text-[11px] font-medium uppercase tracking-widest text-muted-foreground"

    set :text, "or"
  end

  # ── Flash messages ─────────────────────────────────────────────────────────

  override Components.Flash do
    set :message_class_info, """
    fixed top-4 right-4 z-50 flex w-80 items-start gap-3 rounded-lg
    border border-border bg-card p-4 text-sm text-card-foreground shadow-md
    sm:w-96
    """

    set :message_class_error, """
    fixed top-4 right-4 z-50 flex w-80 items-start gap-3 rounded-lg
    border border-destructive/40 bg-destructive/5 p-4 text-sm text-destructive shadow-md
    sm:w-96
    """
  end

  # ── OAuth2 button ──────────────────────────────────────────────────────────

  override Components.OAuth2 do
    set :root_class, "w-full"

    set :link_class, """
    inline-flex w-full items-center justify-center gap-2.5 rounded-lg
    border border-input bg-card px-4 py-2.5
    text-sm font-medium text-foreground
    transition-colors hover:bg-muted
    focus:outline-none focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring
    """

    set :icon_class, "size-4 shrink-0"
    set :icon_src, nil
  end

  # ── Apple button ───────────────────────────────────────────────────────────

  override Components.Apple do
    set :root_class, "w-full"

    set :link_class, """
    inline-flex w-full items-center justify-center gap-2.5 rounded-lg
    border border-transparent bg-foreground px-4 py-2.5
    text-sm font-medium text-background
    transition-opacity hover:opacity-90 active:opacity-80
    focus:outline-none focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring
    """

    set :icon_class, "size-4 shrink-0"
  end

  # ── Magic link ─────────────────────────────────────────────────────────────

  override Components.MagicLink do
    set :root_class, "w-full space-y-4"
    set :label_class, "text-sm font-medium text-foreground"
    set :form_class, "w-full space-y-3"

    set :request_flash_text,
        "If this email is registered, you'll receive a sign-in link shortly."

    set :disable_button_text, "Sending…"
  end

  override Components.MagicLink.Input do
    set :submit_class, """
    mt-1 inline-flex w-full items-center justify-center rounded-lg
    border border-transparent bg-primary px-4 py-2.5
    text-sm font-semibold text-primary-foreground
    transition-opacity hover:opacity-90 active:opacity-80
    focus:outline-none focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring
    disabled:cursor-not-allowed disabled:opacity-50
    """

    set :input_class, """
    block w-full rounded-lg border border-input bg-transparent px-3 py-2
    text-sm text-foreground placeholder:text-muted-foreground/60
    focus:outline-none focus:ring-2 focus:ring-ring focus:ring-offset-0
    disabled:cursor-not-allowed disabled:opacity-50
    transition-colors
    """

    set :input_debounce, 350
    set :remember_me_class, "flex items-center gap-2 mt-1"
    set :remember_me_input_label, "Remember me"
    set :checkbox_class, "size-3.5 accent-primary"
    set :checkbox_label_class, "text-sm text-muted-foreground select-none"
    set :submit_label, "Send sign-in link"
  end
end
