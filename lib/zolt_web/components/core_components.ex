defmodule ZoltWeb.CoreComponents do
  @moduledoc """
  Provides core UI components.

    * [Tailwind CSS](https://tailwindcss.com) - the foundational framework
      we build on. You will use it for layout, sizing, flexbox, grid, and
      spacing.

    * [Heroicons](https://heroicons.com) - see `icon/1` for usage.

    * [Phoenix.Component](https://hexdocs.pm/phoenix_live_view/Phoenix.Component.html) -
      the component system used by Phoenix. Some components, such as `<.link>`
      and `<.form>`, are defined there.

  """
  use Phoenix.Component
  use Gettext, backend: ZoltWeb.Gettext

  alias Phoenix.LiveView.JS

  @doc """
  Renders flash notices.

  ## Examples

      <.flash kind={:info} flash={@flash} />
      <.flash kind={:info} phx-mounted={show("#flash")}>Welcome Back!</.flash>
  """
  attr :id, :string, doc: "the optional id of flash container"
  attr :flash, :map, default: %{}, doc: "the map of flash messages to display"
  attr :title, :string, default: nil
  attr :kind, :atom, values: [:info, :error], doc: "used for styling and flash lookup"
  attr :rest, :global, doc: "the arbitrary HTML attributes to add to the flash container"

  slot :inner_block, doc: "the optional inner block that renders the flash message"

  def flash(assigns) do
    assigns = assign_new(assigns, :id, fn -> "flash-#{assigns.kind}" end)

    ~H"""
    <div
      :if={msg = render_slot(@inner_block) || Phoenix.Flash.get(@flash, @kind)}
      id={@id}
      phx-click={JS.push("lv:clear-flash", value: %{key: @kind}) |> hide("##{@id}")}
      role="alert"
      class={[
        "fixed top-4 right-4 z-50 w-80 sm:w-96",
        "flex items-start gap-3 rounded-lg border p-4 shadow-md",
        "bg-card text-card-foreground backdrop-blur",
        @kind == :info && "border-border",
        @kind == :error && "border-destructive/40 bg-destructive/5"
      ]}
      {@rest}
    >
      <.icon
        :if={@kind == :info}
        name="hero-information-circle"
        class="mt-0.5 size-5 shrink-0 text-muted-foreground"
      />
      <.icon
        :if={@kind == :error}
        name="hero-exclamation-circle"
        class="mt-0.5 size-5 shrink-0 text-destructive"
      />
      <div class="min-w-0 flex-1">
        <p :if={@title} class="text-sm font-semibold">{@title}</p>
        <p class={["text-sm", @title && "text-muted-foreground"]}>{msg}</p>
      </div>
      <button
        type="button"
        class="shrink-0 cursor-pointer text-muted-foreground transition-colors hover:text-foreground"
        aria-label={gettext("close")}
      >
        <.icon name="hero-x-mark" class="size-4" />
      </button>
    </div>
    """
  end

  @doc """
  Renders a button with navigation support.

  ## Examples

      <.button>Send!</.button>
      <.button phx-click="go" variant="primary">Send!</.button>
      <.button navigate={~p"/"}>Home</.button>
  """
  attr :rest, :global, include: ~w(href navigate patch method download name value disabled)
  attr :class, :string, default: nil
  attr :outline, :boolean, default: false
  attr :plain, :boolean, default: false
  slot :inner_block, required: true

  def button(assigns) do
    ~H"""
    <.link
      :if={@rest[:href] || @rest[:navigate] || @rest[:patch]}
      class={[button_classes(@outline, @plain), @class]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </.link>
    <button
      :if={!(@rest[:href] || @rest[:navigate] || @rest[:patch])}
      class={[button_classes(@outline, @plain), @class]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </button>
    """
  end

  defp button_classes(outline, plain) do
    base = [
      "relative isolate inline-flex items-center justify-center gap-x-2 rounded-lg border",
      "text-base/6 font-semibold",
      "px-3.5 py-2.5 sm:px-3 sm:py-1.5 sm:text-sm/6",
      "focus:outline-none focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring",
      "disabled:opacity-50"
    ]

    cond do
      outline ->
        base ++
          [
            "border-input text-foreground",
            "hover:bg-muted"
          ]

      plain ->
        base ++
          [
            "border-transparent text-foreground",
            "hover:bg-muted"
          ]

      true ->
        base ++
          [
            "border-transparent bg-primary text-primary-foreground",
            "before:absolute before:inset-0 before:-z-10 before:rounded-[calc(0.5rem-1px)] before:bg-primary before:shadow-sm",
            "dark:before:hidden dark:bg-primary",
            "after:absolute after:inset-0 after:-z-10 after:rounded-[calc(0.5rem-1px)]",
            "hover:after:bg-white/10 active:after:bg-white/10",
            "dark:border-white/5 dark:after:-inset-px dark:after:rounded-lg"
          ]
    end
  end

  @doc """
  Renders a header with title.
  """
  slot :inner_block, required: true
  slot :subtitle
  slot :actions

  def header(assigns) do
    ~H"""
    <header class={[@actions != [] && "flex items-center justify-between gap-6", "pb-4"]}>
      <div>
        <h1 class="text-2xl/8 font-semibold text-foreground sm:text-xl/8">
          {render_slot(@inner_block)}
        </h1>
        <p :if={@subtitle != []} class="text-base/7 text-muted-foreground sm:text-sm/6">
          {render_slot(@subtitle)}
        </p>
      </div>
      <div class="flex-none">{render_slot(@actions)}</div>
    </header>
    """
  end

  # ── Text ──────────────────────────────────────────────────────────────────

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def text(assigns) do
    ~H"""
    <p data-slot="text" class={["text-base/6 text-muted-foreground sm:text-sm/6", @class]} {@rest}>
      {render_slot(@inner_block)}
    </p>
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global, include: ~w(href navigate patch method)
  slot :inner_block, required: true

  def text_link(assigns) do
    ~H"""
    <.link
      class={[
        "text-foreground underline decoration-muted-foreground hover:decoration-foreground",
        @class
      ]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </.link>
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def strong(assigns) do
    ~H"""
    <strong class={["font-medium text-foreground", @class]} {@rest}>
      {render_slot(@inner_block)}
    </strong>
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def code(assigns) do
    ~H"""
    <code
      class={[
        "rounded-sm border border-border bg-muted px-0.5",
        "text-sm font-medium text-foreground sm:text-[0.8125rem]",
        @class
      ]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </code>
    """
  end

  # ── Badge ─────────────────────────────────────────────────────────────────

  @badge_colors %{
    "red" => "bg-red-500/15 text-red-700 dark:bg-red-500/10 dark:text-red-400",
    "orange" => "bg-orange-500/15 text-orange-700 dark:bg-orange-500/10 dark:text-orange-400",
    "amber" => "bg-amber-400/20 text-amber-700 dark:bg-amber-400/10 dark:text-amber-400",
    "yellow" => "bg-yellow-400/20 text-yellow-700 dark:bg-yellow-400/10 dark:text-yellow-300",
    "lime" => "bg-lime-400/20 text-lime-700 dark:bg-lime-400/10 dark:text-lime-300",
    "green" => "bg-green-500/15 text-green-700 dark:bg-green-500/10 dark:text-green-400",
    "emerald" =>
      "bg-emerald-500/15 text-emerald-700 dark:bg-emerald-500/10 dark:text-emerald-400",
    "teal" => "bg-teal-500/15 text-teal-700 dark:bg-teal-500/10 dark:text-teal-300",
    "cyan" => "bg-cyan-400/20 text-cyan-700 dark:bg-cyan-400/10 dark:text-cyan-300",
    "sky" => "bg-sky-500/15 text-sky-700 dark:bg-sky-500/10 dark:text-sky-300",
    "blue" => "bg-blue-500/15 text-blue-700 dark:text-blue-400",
    "indigo" => "bg-indigo-500/15 text-indigo-700 dark:text-indigo-400",
    "violet" => "bg-violet-500/15 text-violet-700 dark:text-violet-400",
    "purple" => "bg-purple-500/15 text-purple-700 dark:text-purple-400",
    "fuchsia" =>
      "bg-fuchsia-400/15 text-fuchsia-700 dark:bg-fuchsia-400/10 dark:text-fuchsia-400",
    "pink" => "bg-pink-400/15 text-pink-700 dark:bg-pink-400/10 dark:text-pink-400",
    "rose" => "bg-rose-400/15 text-rose-700 dark:bg-rose-400/10 dark:text-rose-400",
    "zinc" => "bg-zinc-600/10 text-zinc-700 dark:bg-white/5 dark:text-zinc-400"
  }

  attr :color, :string,
    default: "zinc",
    values:
      ~w(red orange amber yellow lime green emerald teal cyan sky blue indigo violet purple fuchsia pink rose zinc)

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def badge(assigns) do
    ~H"""
    <span
      class={[
        "inline-flex items-center gap-x-1.5 rounded-md px-1.5 py-0.5",
        "text-sm/5 font-medium sm:text-xs/5",
        badge_color(@color),
        @class
      ]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </span>
    """
  end

  attr :color, :string,
    default: "zinc",
    values:
      ~w(red orange amber yellow lime green emerald teal cyan sky blue indigo violet purple fuchsia pink rose zinc)

  attr :class, :string, default: nil
  attr :rest, :global, include: ~w(href navigate patch method)
  slot :inner_block, required: true

  def badge_button(assigns) do
    ~H"""
    <.link
      :if={@rest[:href] || @rest[:navigate] || @rest[:patch]}
      class={[
        "group relative inline-flex rounded-md",
        "focus:outline-none focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring",
        @class
      ]}
      {@rest}
    >
      <.badge color={@color}>{render_slot(@inner_block)}</.badge>
    </.link>
    <button
      :if={!(@rest[:href] || @rest[:navigate] || @rest[:patch])}
      class={[
        "group relative inline-flex rounded-md",
        "focus:outline-none focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring",
        @class
      ]}
      {@rest}
    >
      <.badge color={@color}>{render_slot(@inner_block)}</.badge>
    </button>
    """
  end

  defp badge_color(color), do: Map.get(@badge_colors, color, @badge_colors["zinc"])

  @doc """
  Renders a table with generic styling.

  ## Examples

      <.table id="users" rows={@users}>
        <:col :let={user} label="id">{user.id}</:col>
        <:col :let={user} label="username">{user.username}</:col>
      </.table>
  """
  attr :id, :string, required: true
  attr :rows, :list, required: true
  attr :row_id, :any, default: nil, doc: "the function for generating the row id"
  attr :row_click, :any, default: nil, doc: "the function for handling phx-click on each row"

  attr :row_item, :any,
    default: &Function.identity/1,
    doc: "the function for mapping each row before calling the :col and :action slots"

  slot :col, required: true do
    attr :label, :string
  end

  slot :action, doc: "the slot for showing user actions in the last table column"

  def table(assigns) do
    assigns =
      with %{rows: %Phoenix.LiveView.LiveStream{}} <- assigns do
        assign(assigns, row_id: assigns.row_id || fn {id, _item} -> id end)
      end

    ~H"""
    <div class="flow-root">
      <div class="overflow-x-auto whitespace-nowrap">
        <div class="inline-block min-w-full align-middle">
          <table class="min-w-full text-left text-sm/6 text-foreground">
            <thead class="text-muted-foreground">
              <tr>
                <th
                  :for={col <- @col}
                  class="border-b border-border px-4 py-2 font-medium first:pl-2 last:pr-2"
                >
                  {col[:label]}
                </th>
                <th :if={@action != []} class="border-b border-border px-4 py-2 last:pr-2">
                  <span class="sr-only">{gettext("Actions")}</span>
                </th>
              </tr>
            </thead>
            <tbody id={@id} phx-update={is_struct(@rows, Phoenix.LiveView.LiveStream) && "stream"}>
              <tr
                :for={row <- @rows}
                id={@row_id && @row_id.(row)}
                class={[@row_click && "hover:bg-muted cursor-pointer"]}
              >
                <td
                  :for={col <- @col}
                  phx-click={@row_click && @row_click.(row)}
                  class="relative border-b border-border px-4 py-4 first:pl-2 last:pr-2"
                >
                  {render_slot(col, @row_item.(row))}
                </td>
                <td
                  :if={@action != []}
                  class="relative w-0 border-b border-border px-4 py-4 last:pr-2"
                >
                  <div class="flex gap-4 font-semibold">
                    <%= for action <- @action do %>
                      {render_slot(action, @row_item.(row))}
                    <% end %>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
    """
  end

  @doc """
  Renders a data list.

  ## Examples

      <.list>
        <:item title="Title">{@post.title}</:item>
        <:item title="Views">{@post.views}</:item>
      </.list>
  """
  slot :item, required: true do
    attr :title, :string, required: true
  end

  def list(assigns) do
    ~H"""
    <dl class="grid grid-cols-1 text-base/6 sm:grid-cols-[min(50%,20rem)_auto] sm:text-sm/6">
      <div :for={item <- @item} class="contents">
        <dt class="col-start-1 border-t border-border pt-3 text-muted-foreground first:border-none sm:py-3">
          {item.title}
        </dt>
        <dd class="pb-3 pt-1 text-foreground sm:border-t sm:border-border sm:py-3 sm:[&:nth-child(2)]:border-none">
          {render_slot(item)}
        </dd>
      </div>
    </dl>
    """
  end

  @doc """
  Renders a [Heroicon](https://heroicons.com).

  Heroicons come in three styles – outline, solid, and mini.
  By default, the outline style is used, but solid and mini may
  be applied by using the `-solid` and `-mini` suffix.

  You can customize the size and colors of the icons by setting
  width, height, and background color classes.

  Icons are extracted from the `deps/heroicons` directory and bundled within
  your compiled app.css by the plugin in `assets/vendor/heroicons.js`.

  ## Examples

      <.icon name="hero-x-mark" />
      <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
  """
  attr :name, :string, required: true
  attr :class, :any, default: "size-4"

  def icon(%{name: "hero-" <> _} = assigns) do
    ~H"""
    <span class={[@name, @class]} />
    """
  end

  ## JS Commands

  def show(js \\ %JS{}, selector) do
    JS.show(js,
      to: selector,
      time: 300,
      transition:
        {"transition-all ease-out duration-300",
         "opacity-0 translate-y-4 sm:translate-y-0 sm:scale-95",
         "opacity-100 translate-y-0 sm:scale-100"}
    )
  end

  def hide(js \\ %JS{}, selector) do
    JS.hide(js,
      to: selector,
      time: 200,
      transition:
        {"transition-all ease-in duration-200", "opacity-100 translate-y-0 sm:scale-100",
         "opacity-0 translate-y-4 sm:translate-y-0 sm:scale-95"}
    )
  end

  @doc """
  Translates an error message using gettext.
  """
  def translate_error({msg, opts}) do
    # When using gettext, we typically pass the strings we want
    # to translate as a static argument:
    #
    #     # Translate the number of files with plural rules
    #     dngettext("errors", "1 file", "%{count} files", count)
    #
    # However the error messages in our forms and APIs are generated
    # dynamically, so we need to translate them by calling Gettext
    # with our gettext backend as first argument. Translations are
    # available in the errors.po file (as we use the "errors" domain).
    if count = opts[:count] do
      Gettext.dngettext(ZoltWeb.Gettext, "errors", msg, msg, count, opts)
    else
      Gettext.dgettext(ZoltWeb.Gettext, "errors", msg, opts)
    end
  end

  @doc """
  Translates the errors for a field from a keyword list of errors.
  """
  def translate_errors(errors, field) when is_list(errors) do
    for {^field, {msg, opts}} <- errors, do: translate_error({msg, opts})
  end
end
