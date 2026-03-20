defmodule ZoltWeb.ComponentsLive do
  use ZoltWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     assign(socket,
       page_title: "Components",
       text_value: "",
       textarea_value: "",
       select_value: "",
       multi_value: [],
       checked_a: false,
       checked_b: true,
       checked_disabled: false
     )}
  end

  @impl true
  def handle_event("noop", _params, socket), do: {:noreply, socket}

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <div class="max-w-2xl mx-auto py-10 space-y-16">
        <div>
          <h1 class="text-2xl font-bold text-foreground">Component Showcase</h1>
          <p class="mt-1 text-sm text-muted-foreground">
            Visual reference for <code class="font-mono text-accent">ZoltWeb.FormComponents</code>.
          </p>
        </div>

        <%!-- ── Input ──────────────────────────────────────────────────── --%>
        <section class="space-y-6">
          <div class="border-b border-border pb-2">
            <h2 class="text-base font-semibold text-foreground">Input</h2>
          </div>

          <div class="grid grid-cols-1 gap-6 sm:grid-cols-2">
            <.input
              type="text"
              id="input-default"
              name="input_default"
              label="Default"
              placeholder="Enter text…"
              value=""
            />

            <.input
              type="email"
              id="input-email"
              name="input_email"
              label="Email"
              description="We'll never share your email."
              placeholder="you@example.com"
              value=""
            />

            <.input
              type="text"
              id="input-prefilled"
              name="input_prefilled"
              label="Pre-filled"
              value="Alice Johnson"
            />

            <.input
              type="text"
              id="input-disabled"
              name="input_disabled"
              label="Disabled"
              value="Cannot touch this"
              disabled
            />

            <.input
              type="password"
              id="input-password"
              name="input_password"
              label="Password"
              placeholder="••••••••"
              value=""
            />

            <.input
              type="number"
              id="input-amount"
              name="input_amount"
              label="Amount"
              placeholder="0.00"
              value=""
            />

            <.input
              type="date"
              id="input-date"
              name="input_date"
              label="Date"
              value=""
            />

            <.input
              type="text"
              id="input-error"
              name="input_error"
              label="With error"
              value="bad input"
              errors={["This field is invalid"]}
            />
          </div>
        </section>

        <%!-- ── Textarea ───────────────────────────────────────────────── --%>
        <section class="space-y-6">
          <div class="border-b border-border pb-2">
            <h2 class="text-base font-semibold text-foreground">Textarea</h2>
          </div>

          <div class="grid grid-cols-1 gap-6 sm:grid-cols-2">
            <.textarea
              id="ta-default"
              name="ta_default"
              label="Notes"
              placeholder="Write something…"
              value=""
              rows="4"
            />

            <.textarea
              id="ta-description"
              name="ta_description"
              label="Description"
              description="Markdown is supported."
              placeholder="# Heading…"
              value=""
              rows="4"
            />

            <.textarea
              id="ta-no-resize"
              name="ta_no_resize"
              label="Fixed height"
              placeholder="Cannot resize"
              resizable={false}
              value=""
              rows="4"
            />

            <.textarea
              id="ta-error"
              name="ta_error"
              label="With error"
              value="oops"
              errors={["Cannot be this short"]}
              rows="4"
            />
          </div>
        </section>

        <%!-- ── Select ────────────────────────────────────────────────── --%>
        <section class="space-y-6">
          <div class="border-b border-border pb-2">
            <h2 class="text-base font-semibold text-foreground">Select</h2>
          </div>

          <div class="grid grid-cols-1 gap-6 sm:grid-cols-2">
            <.select
              id="sel-default"
              name="sel_default"
              label="Account type"
              prompt="Pick one…"
              value=""
              options={[
                {"Checking", "checking"},
                {"Savings", "savings"},
                {"Credit", "credit"},
                {"Investment", "investment"}
              ]}
            />

            <.select
              id="sel-prefilled"
              name="sel_prefilled"
              label="Pre-selected"
              value="savings"
              options={[
                {"Checking", "checking"},
                {"Savings", "savings"},
                {"Credit", "credit"}
              ]}
            />

            <.select
              id="sel-description"
              name="sel_description"
              label="Currency"
              description="Used for all new accounts."
              prompt="Select currency…"
              value=""
              options={[
                {"US Dollar (USD)", "USD"},
                {"Euro (EUR)", "EUR"},
                {"British Pound (GBP)", "GBP"},
                {"Japanese Yen (JPY)", "JPY"}
              ]}
            />

            <.select
              id="sel-disabled"
              name="sel_disabled"
              label="Disabled"
              value="checking"
              options={[
                {"Checking", "checking"},
                {"Savings", "savings"}
              ]}
              disabled
            />

            <.select
              id="sel-error"
              name="sel_error"
              label="With error"
              prompt="Pick one…"
              value=""
              options={[{"Option A", "a"}, {"Option B", "b"}]}
              errors={["Please select an option"]}
            />

            <.select
              id="sel-multi"
              name="sel_multi[]"
              label="Multi-select"
              description="Hold ⌘ / Ctrl to pick multiple."
              multiple={true}
              value={["checking", "savings"]}
              options={[
                {"Checking", "checking"},
                {"Savings", "savings"},
                {"Credit", "credit"},
                {"Investment", "investment"}
              ]}
            />
          </div>
        </section>

        <%!-- ── Checkbox ───────────────────────────────────────────────── --%>
        <section class="space-y-6">
          <div class="border-b border-border pb-2">
            <h2 class="text-base font-semibold text-foreground">Checkbox</h2>
          </div>

          <div class="space-y-4">
            <%!-- Standalone --%>
            <.checkbox
              id="chk-unchecked"
              name="chk_unchecked"
              label="Unchecked"
              checked={false}
            />

            <.checkbox
              id="chk-checked"
              name="chk_checked"
              label="Checked"
              checked={true}
            />

            <.checkbox
              id="chk-disabled"
              name="chk_disabled"
              label="Disabled"
              checked={false}
              disabled
            />

            <.checkbox
              id="chk-disabled-checked"
              name="chk_disabled_checked"
              label="Disabled + checked"
              checked={true}
              disabled
            />

            <.checkbox
              id="chk-error"
              name="chk_error"
              label="With error"
              checked={false}
              errors={["You must accept the terms"]}
            />
          </div>

          <%!-- CheckboxGroup via checkbox_field / checkbox_group --%>
          <div class="pt-2">
            <p class="text-sm font-medium text-foreground mb-3">Group</p>
            <.checkbox_group>
              <.checkbox_field>
                <.checkbox id="grp-a" name="grp[]" value="income" checked={false} />
                <.field_label for="grp-a">Income</.field_label>
                <.field_description>Salary, freelance, dividends.</.field_description>
              </.checkbox_field>

              <.checkbox_field>
                <.checkbox id="grp-b" name="grp[]" value="expense" checked={true} />
                <.field_label for="grp-b">Expense</.field_label>
                <.field_description>Bills, subscriptions, one-off purchases.</.field_description>
              </.checkbox_field>

              <.checkbox_field>
                <.checkbox id="grp-c" name="grp[]" value="transfer" checked={false} />
                <.field_label for="grp-c">Transfer</.field_label>
                <.field_description>Moves money between your own accounts.</.field_description>
              </.checkbox_field>
            </.checkbox_group>
          </div>
        </section>

        <%!-- ── Fieldset ──────────────────────────────────────────────── --%>
        <section class="space-y-6">
          <div class="border-b border-border pb-2">
            <h2 class="text-base font-semibold text-foreground">Fieldset</h2>
          </div>

          <.fieldset>
            <.legend>New Transaction</.legend>
            <.field_description>
              Fill in the details below to record a transaction.
            </.field_description>

            <.field_group>
              <.field>
                <.field_label for="fs-desc">Description</.field_label>
                <.input
                  id="fs-desc"
                  name="fs_desc"
                  type="text"
                  placeholder="Coffee, rent, paycheck…"
                  value=""
                />
              </.field>

              <.field>
                <.field_label for="fs-amount">Amount</.field_label>
                <.field_description>Positive for income, negative for expenses.</.field_description>
                <.input id="fs-amount" name="fs_amount" type="number" placeholder="0.00" value="" />
              </.field>

              <.field>
                <.field_label for="fs-type">Account type</.field_label>
                <.select
                  id="fs-type"
                  name="fs_type"
                  prompt="Select…"
                  value=""
                  options={[
                    {"Checking", "checking"},
                    {"Savings", "savings"},
                    {"Credit", "credit"}
                  ]}
                />
              </.field>

              <.field>
                <.field_label for="fs-notes">Notes</.field_label>
                <.textarea
                  id="fs-notes"
                  name="fs_notes"
                  placeholder="Optional notes…"
                  value=""
                  rows="3"
                />
              </.field>

              <.field>
                <.checkbox
                  id="fs-transfer"
                  name="fs_transfer"
                  label="Mark as transfer"
                  checked={false}
                />
              </.field>
            </.field_group>
          </.fieldset>
        </section>
      </div>
    </Layouts.app>
    """
  end
end
