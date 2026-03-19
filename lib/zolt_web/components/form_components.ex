defmodule ZoltWeb.FormComponents do
  @moduledoc """
  Form UI components ported from the JSX reference library.

  Includes: Fieldset, Field, Label, Description, Input,
            Textarea, Checkbox, Select and related helpers.
  """
  use Phoenix.Component
  use Gettext, backend: ZoltWeb.Gettext

  import ZoltWeb.CoreComponents, only: [icon: 1, translate_error: 1]

  # ── Fieldset ──────────────────────────────────────────────────────────────

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def fieldset(assigns) do
    ~H"""
    <fieldset
      class={[
        "*:data-[slot=text]:mt-1 [&>*+[data-slot=control]]:mt-6",
        @class
      ]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </fieldset>
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def legend(assigns) do
    ~H"""
    <legend
      data-slot="legend"
      class={[
        "text-base/6 font-semibold text-text",
        "data-disabled:opacity-50 sm:text-sm/6",
        @class
      ]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </legend>
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def field_group(assigns) do
    ~H"""
    <div data-slot="control" class={["space-y-8", @class]} {@rest}>
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def field(assigns) do
    ~H"""
    <div
      class={[
        "[&>[data-slot=label]+[data-slot=control]]:mt-3",
        "[&>[data-slot=label]+[data-slot=description]]:mt-1",
        "[&>[data-slot=description]+[data-slot=control]]:mt-3",
        "[&>[data-slot=control]+[data-slot=description]]:mt-3",
        "[&>[data-slot=control]+[data-slot=error]]:mt-3",
        "*:data-[slot=label]:font-medium",
        @class
      ]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr :class, :string, default: nil
  attr :for, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def field_label(assigns) do
    ~H"""
    <label
      data-slot="label"
      for={@for}
      class={[
        "text-sm/6 font-medium text-text select-none",
        "data-disabled:opacity-50",
        @class
      ]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </label>
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def field_description(assigns) do
    ~H"""
    <p
      data-slot="description"
      class={[
        "text-sm/6 text-text-muted data-disabled:opacity-50",
        @class
      ]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </p>
    """
  end

  slot :inner_block, required: true

  def error(assigns) do
    ~H"""
    <p data-slot="error" class="mt-1.5 flex gap-2 items-center text-sm text-negative">
      <.icon name="hero-exclamation-circle" class="size-4 shrink-0" />
      {render_slot(@inner_block)}
    </p>
    """
  end

  # ── Input ─────────────────────────────────────────────────────────────────

  attr :id, :any, default: nil
  attr :name, :any
  attr :label, :string, default: nil
  attr :description, :string, default: nil
  attr :value, :any

  attr :type, :string,
    default: "text",
    values: ~w(color date datetime-local email file month number password
               search tel text time url week hidden)

  attr :field, Phoenix.HTML.FormField,
    doc: "a form field struct retrieved from the form, for example: @form[:email]"

  attr :errors, :list, default: []
  attr :class, :string, default: nil
  attr :rest, :global,
    include: ~w(accept autocomplete capture cols disabled form list max maxlength
                min minlength pattern placeholder readonly required rows size step)

  def input(%{field: %Phoenix.HTML.FormField{} = field} = assigns) do
    errors = if Phoenix.Component.used_input?(field), do: field.errors, else: []

    assigns
    |> assign(field: nil, id: assigns.id || field.id)
    |> assign(:errors, Enum.map(errors, &translate_error(&1)))
    |> assign_new(:name, fn -> field.name end)
    |> assign_new(:value, fn -> field.value end)
    |> input()
  end

  def input(%{type: "hidden"} = assigns) do
    ~H"""
    <input type="hidden" id={@id} name={@name} value={@value} {@rest} />
    """
  end

  def input(assigns) do
    ~H"""
    <div class={@class}>
      <.field_label :if={@label} for={@id}>{@label}</.field_label>
      <.field_description :if={@description}>{@description}</.field_description>
      <span
        data-slot="control"
        class={[
          "relative block w-full mt-3",
          "before:absolute before:inset-px before:rounded-[calc(0.5rem-1px)] before:bg-surface before:shadow-sm",
          "dark:before:hidden",
          "after:pointer-events-none after:absolute after:inset-0 after:rounded-lg after:ring-transparent after:ring-inset",
          "focus-within:after:ring-2 focus-within:after:ring-accent",
          "has-disabled:opacity-50 has-disabled:before:bg-bg-subtle has-disabled:before:shadow-none"
        ]}
      >
        <input
          type={@type}
          id={@id}
          name={@name}
          value={Phoenix.HTML.Form.normalize_value(@type, @value)}
          data-invalid={@errors != [] && true}
          class={[
            "relative block w-full appearance-none rounded-lg",
            "px-3.5 py-2.5 sm:px-3 sm:py-1.5",
            "text-base/6 text-text placeholder:text-text-faint sm:text-sm/6",
            "border border-border-strong hover:border-border-strong/70",
            "dark:border-border dark:hover:border-border-strong",
            "bg-transparent dark:bg-surface",
            "focus:outline-none",
            "data-[invalid]:border-negative data-[invalid]:hover:border-negative",
            "dark:data-[invalid]:border-negative dark:data-[invalid]:hover:border-negative",
            "disabled:border-border disabled:opacity-50",
            "dark:disabled:border-border dark:disabled:bg-bg-subtle",
            "dark:[color-scheme:dark]"
          ]}
          {@rest}
        />
      </span>
      <.error :for={msg <- @errors}>{msg}</.error>
    </div>
    """
  end

  # ── Textarea
  # ── Textarea ──────────────────────────────────────────────────────────────

  attr :id, :any, default: nil
  attr :name, :any
  attr :label, :string, default: nil
  attr :description, :string, default: nil
  attr :value, :any
  attr :resizable, :boolean, default: true
  attr :errors, :list, default: []
  attr :class, :string, default: nil
  attr :field, Phoenix.HTML.FormField,
    doc: "a form field struct retrieved from the form, for example: @form[:email]"

  attr :rest, :global,
    include: ~w(autocomplete cols disabled form maxlength minlength
                placeholder readonly required rows)

  def textarea(%{field: %Phoenix.HTML.FormField{} = field} = assigns) do
    errors = if Phoenix.Component.used_input?(field), do: field.errors, else: []

    assigns
    |> assign(field: nil, id: assigns.id || field.id)
    |> assign(:errors, Enum.map(errors, &translate_error(&1)))
    |> assign_new(:name, fn -> field.name end)
    |> assign_new(:value, fn -> field.value end)
    |> textarea()
  end

  def textarea(assigns) do
    ~H"""
    <div class={@class}>
      <.field_label :if={@label} for={@id}>{@label}</.field_label>
      <.field_description :if={@description}>{@description}</.field_description>
      <span
        data-slot="control"
        class={[
          "relative block w-full mt-3",
          "before:absolute before:inset-px before:rounded-[calc(0.5rem-1px)] before:bg-surface before:shadow-sm",
          "dark:before:hidden",
          "after:pointer-events-none after:absolute after:inset-0 after:rounded-lg after:ring-transparent after:ring-inset",
          "focus-within:after:ring-2 focus-within:after:ring-accent",
          "has-disabled:opacity-50 has-disabled:before:bg-bg-subtle has-disabled:before:shadow-none"
        ]}
      >
        <textarea
          id={@id}
          name={@name}
          data-invalid={@errors != [] && true}
          class={[
            "relative block h-full w-full appearance-none rounded-lg",
            "px-3.5 py-2.5 sm:px-3 sm:py-1.5",
            "text-base/6 text-text placeholder:text-text-faint sm:text-sm/6",
            "border border-border-strong hover:border-border-strong/70",
            "dark:border-border dark:hover:border-border-strong",
            "bg-transparent dark:bg-surface",
            "focus:outline-none",
            "data-[invalid]:border-negative data-[invalid]:hover:border-negative",
            "dark:data-[invalid]:border-negative dark:data-[invalid]:hover:border-negative",
            "disabled:border-border",
            "dark:disabled:border-border dark:disabled:bg-bg-subtle",
            if(@resizable, do: "resize-y", else: "resize-none")
          ]}
          {@rest}
        >{Phoenix.HTML.Form.normalize_value("textarea", @value)}</textarea>
      </span>
      <.error :for={msg <- @errors}>{msg}</.error>
    </div>
    """
  end

  # ── Checkbox
  # ── Checkbox ──────────────────────────────────────────────────────────────

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def checkbox_group(assigns) do
    ~H"""
    <div
      data-slot="control"
      class={[
        "space-y-3",
        "has-[*[data-slot=description]]:space-y-6",
        "has-[*[data-slot=description]]:*:[data-slot=label]:font-medium",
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

  def checkbox_field(assigns) do
    ~H"""
    <div
      data-slot="field"
      class={[
        "grid grid-cols-[1.125rem_1fr] items-center gap-x-4 gap-y-1 sm:grid-cols-[1rem_1fr]",
        "*:data-[slot=control]:col-start-1 *:data-[slot=control]:row-start-1 *:data-[slot=control]:justify-self-center",
        "*:data-[slot=label]:col-start-2 *:data-[slot=label]:row-start-1 *:data-[slot=label]:justify-self-start",
        "*:data-[slot=description]:col-start-2 *:data-[slot=description]:row-start-2",
        "has-[*[data-slot=description]]:*:[data-slot=label]:font-medium",
        @class
      ]}
      {@rest}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr :id, :any, default: nil
  attr :name, :any
  attr :label, :string, default: nil
  attr :description, :string, default: nil
  attr :value, :any, default: "true"
  attr :checked, :boolean, default: false
  attr :errors, :list, default: []
  attr :class, :string, default: nil
  attr :field, Phoenix.HTML.FormField

  attr :rest, :global, include: ~w(disabled form required)

  def checkbox(%{field: %Phoenix.HTML.FormField{} = field} = assigns) do
    errors = if Phoenix.Component.used_input?(field), do: field.errors, else: []

    assigns
    |> assign(field: nil, id: assigns.id || field.id)
    |> assign(:errors, Enum.map(errors, &translate_error(&1)))
    |> assign_new(:name, fn -> field.name end)
    |> assign_new(:checked, fn ->
      Phoenix.HTML.Form.normalize_value("checkbox", field.value)
    end)
    |> checkbox()
  end

  def checkbox(assigns) do
    ~H"""
    <div class={@class}>
      <label class="group inline-flex cursor-pointer items-center gap-x-4 focus:outline-none">
        <input
          type="hidden"
          name={@name}
          value="false"
          disabled={@rest[:disabled]}
          form={@rest[:form]}
        />
        <span data-slot="control" class="relative inline-flex items-center justify-center">
          <input
            type="checkbox"
            id={@id}
            name={@name}
            value={@value}
            checked={@checked}
            class="peer sr-only"
            {@rest}
          />
          <%!-- Visible box --%>
          <span class={[
            "relative isolate flex size-[1.125rem] items-center justify-center rounded-[0.3125rem] sm:size-4",
            "before:absolute before:inset-0 before:-z-10 before:rounded-[calc(0.3125rem-1px)] before:bg-surface before:shadow-sm",
            "dark:before:hidden dark:bg-bg-subtle",
            "border border-border-strong",
            "peer-checked:border-accent peer-checked:bg-accent peer-checked:before:bg-accent",
            "dark:peer-checked:border-accent dark:peer-checked:bg-accent",
            "peer-hover:border-border-strong/70 peer-checked:peer-hover:border-accent",
            "peer-focus:outline peer-focus:outline-2 peer-focus:outline-offset-2 peer-focus:outline-accent",
            "peer-disabled:opacity-50 peer-disabled:cursor-not-allowed",
            "after:absolute after:inset-0 after:rounded-[calc(0.3125rem-1px)] after:shadow-[inset_0_1px_theme(colors.white/15%)]",
            "dark:after:hidden"
          ]}>
            <svg
              class="size-4 sm:size-3.5 stroke-white opacity-0 peer-checked:opacity-100"
              viewBox="0 0 14 14"
              fill="none"
              aria-hidden="true"
            >
              <path
                d="M3 8L6 11L11 3.5"
                stroke-width="2"
                stroke-linecap="round"
                stroke-linejoin="round"
              />
            </svg>
          </span>
        </span>
        <span :if={@label} data-slot="label" class="text-sm/6 text-text select-none">
          {@label}
        </span>
      </label>
      <.field_description :if={@description}>{@description}</.field_description>
      <.error :for={msg <- @errors}>{msg}</.error>
    </div>
    """
  end

  # ── Select
  # ── Select ────────────────────────────────────────────────────────────────

  attr :id, :any, default: nil
  attr :name, :any
  attr :label, :string, default: nil
  attr :description, :string, default: nil
  attr :value, :any
  attr :multiple, :boolean, default: false
  attr :prompt, :string, default: nil
  attr :options, :list, doc: "the options to pass to Phoenix.HTML.Form.options_for_select/2"
  attr :errors, :list, default: []
  attr :class, :string, default: nil
  attr :field, Phoenix.HTML.FormField,
    doc: "a form field struct retrieved from the form, for example: @form[:role]"

  attr :rest, :global, include: ~w(disabled form required)

  def select(%{field: %Phoenix.HTML.FormField{} = field} = assigns) do
    errors = if Phoenix.Component.used_input?(field), do: field.errors, else: []

    assigns
    |> assign(field: nil, id: assigns.id || field.id)
    |> assign(:errors, Enum.map(errors, &translate_error(&1)))
    |> assign_new(:name, fn ->
      if assigns.multiple, do: field.name <> "[]", else: field.name
    end)
    |> assign_new(:value, fn -> field.value end)
    |> select()
  end

  def select(assigns) do
    ~H"""
    <div class={@class}>
      <.field_label :if={@label} for={@id}>{@label}</.field_label>
      <.field_description :if={@description}>{@description}</.field_description>
      <span
        data-slot="control"
        class={[
          "group relative block w-full mt-3",
          "before:absolute before:inset-px before:rounded-[calc(0.5rem-1px)] before:bg-surface before:shadow-sm",
          "dark:before:hidden",
          "after:pointer-events-none after:absolute after:inset-0 after:rounded-lg after:ring-transparent after:ring-inset",
          "has-[select:focus]:after:ring-2 has-[select:focus]:after:ring-accent",
          "has-[select:disabled]:opacity-50 has-[select:disabled]:before:bg-bg-subtle has-[select:disabled]:before:shadow-none"
        ]}
      >
        <select
          id={@id}
          name={@name}
          multiple={@multiple}
          data-invalid={@errors != [] && true}
          class={[
            "relative block w-full appearance-none rounded-lg",
            "py-2.5 sm:py-1.5",
            if(@multiple,
              do: "px-3.5 sm:px-3",
              else: "pl-3.5 pr-10 sm:pl-3 sm:pr-9"
            ),
            "[&_optgroup]:font-semibold",
            "text-base/6 text-text sm:text-sm/6",
            "dark:*:text-text dark:*:bg-surface",
            "border border-border-strong hover:border-border-strong/70",
            "dark:border-border dark:hover:border-border-strong",
            "bg-transparent dark:bg-surface",
            "focus:outline-none",
            "data-[invalid]:border-negative data-[invalid]:hover:border-negative",
            "dark:data-[invalid]:border-negative dark:data-[invalid]:hover:border-negative",
            "disabled:border-border disabled:opacity-100",
            "dark:disabled:border-border dark:disabled:bg-bg-subtle"
          ]}
          {@rest}
        >
          <option :if={@prompt} value="">{@prompt}</option>
          {Phoenix.HTML.Form.options_for_select(@options, @value)}
        </select>
        <%!-- Chevron icon — only shown for single select --%>
        <span
          :if={!@multiple}
          class="pointer-events-none absolute inset-y-0 right-0 flex items-center pr-2"
          aria-hidden="true"
        >
          <.icon
            name="hero-chevron-up-down"
            class="size-5 sm:size-4 text-text-muted group-has-[select:disabled]:text-text-faint"
          />
        </span>
      </span>
      <.error :for={msg <- @errors}>{msg}</.error>
    </div>
    """
  end
end
