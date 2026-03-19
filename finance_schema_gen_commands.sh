#!/bin/bash
# ============================================================
#  Ash Resource Generator Commands — Finance App MVP
#  Entities: User, Account, Category, Transaction,
#            RecurringItem, Debt, DebtPayment
#
#  Uses AshMoney.Types.Money (:money shorthand) for all
#  monetary fields. This requires:
#
#  1. In mix.exs:      {:ash_money, "~> 0.2.5"},
#                      {:ex_money_sql, "~> 1.0"}
#
#  2. In config.exs:   config :ash, :custom_types, money: AshMoney.Types.Money
#                      config :ash, :known_types, [AshMoney.Types.Money]
#
#  3. In your Repo:    def installed_extensions do
#                        [..., AshMoney.AshPostgresExtension]
#                      end
#
#  4. After config:    mix deps.compile ash --force
#
#  Replace "Zolt" with your actual app module name.
# ============================================================


# ── 1. USERS ────────────────────────────────────────────────
mix ash.gen.resource Zolt.Accounts.User \
  --uuid-primary-key id \
  --attribute email:string:required:public \
  --attribute full_name:string:public \
  --attribute default_currency:string:required:public \
  --attribute timezone:string:required:public \
  --default-actions read \
  --timestamps \
  --extend postgres

# NOTE — add after generation:
#
#   actions do
#     create :register do
#       change fn changeset, _ ->
#         Ash.Changeset.update_change(changeset, :email, &String.downcase/1)
#       end
#     end
#
#     update :update do
#       change fn changeset, _ ->
#         Ash.Changeset.update_change(changeset, :email, &String.downcase/1)
#       end
#     end
#   end
#
#   identities do
#     identity :unique_email, [:email]
#   end


# ── 2. ACCOUNTS ─────────────────────────────────────────────
mix ash.gen.resource Zolt.Finance.Account \
  --uuid-primary-key id \
  --attribute name:string:required:public \
  --attribute type:atom:required:public \
  --attribute balance:money:required:public \
  --attribute credit_limit:money:public \
  --attribute is_active:boolean:required:public \
  --attribute include_in_net_worth:boolean:required:public \
  --attribute notes:string:public \
  --relationship belongs_to:user:Zolt.Accounts.User:required \
  --default-actions read \
  --timestamps \
  --extend postgres

# NOTE — atom constraint for :type:
#
#   attribute :type, :atom do
#     constraints one_of: [:checking, :savings, :credit, :loan,
#                          :mortgage, :investment, :cash, :other]
#     allow_nil? false
#   end
#
#  Default balance to zero in the user's preferred currency:
#
#   attribute :balance, :money do
#     allow_nil? false
#     default Money.new(0, "USD")
#   end


# ── 3. CATEGORIES ────────────────────────────────────────────
# Flat list for MVP — no parent_id hierarchy.
mix ash.gen.resource Zolt.Finance.Category \
  --uuid-primary-key id \
  --attribute name:string:required:public \
  --attribute color:string:public \
  --attribute icon:string:public \
  --attribute is_system:boolean:required:public \
  --attribute is_income:boolean:required:public \
  --relationship belongs_to:user:Zolt.Accounts.User \
  --default-actions read \
  --timestamps \
  --extend postgres

# NOTE — system categories have no user_id (nullable belongs_to is the default).
# Add a validation to enforce the constraint:
#
#   validate fn changeset, _ ->
#     is_sys = Ash.Changeset.get_attribute(changeset, :is_system)
#     user   = Ash.Changeset.get_attribute(changeset, :user_id)
#     if is_sys && user do
#       {:error, field: :user_id, message: "must be nil for system categories"}
#     else
#       :ok
#     end
#   end


# ── 4. TRANSACTIONS ──────────────────────────────────────────
mix ash.gen.resource Zolt.Finance.Transaction \
  --uuid-primary-key id \
  --attribute amount:money:required:public \
  --attribute transaction_date:date:required:public \
  --attribute description:string:required:public \
  --attribute notes:string:public \
  --attribute is_transfer:boolean:required:public \
  --relationship belongs_to:account:Zolt.Finance.Account:required \
  --relationship belongs_to:category:Zolt.Finance.Category \
  --default-actions read \
  --timestamps \
  --extend postgres

# NOTE — add self-referencing transfer peer manually:
#
#   belongs_to :transfer_peer, Zolt.Finance.Transaction do
#     allow_nil? true
#     attribute_writable? true
#   end
#
#   validate fn changeset, _ ->
#     peer = Ash.Changeset.get_attribute(changeset, :transfer_peer_id)
#     is_t = Ash.Changeset.get_attribute(changeset, :is_transfer)
#     if peer && !is_t do
#       {:error, field: :transfer_peer_id, message: "only valid when is_transfer is true"}
#     else
#       :ok
#     end
#   end
#
#  Amount sign convention: positive = money in (income, credit),
#  negative = money out (expense, debit). Enforce with:
#
#   validate fn changeset, _ ->
#     case Ash.Changeset.get_attribute(changeset, :amount) do
#       %Money{amount: a} when a == Decimal.new(0) ->
#         {:error, field: :amount, message: "cannot be zero"}
#       _ -> :ok
#     end
#   end


# ── 5. RECURRING ITEMS ───────────────────────────────────────
mix ash.gen.resource Zolt.Finance.RecurringItem \
  --uuid-primary-key id \
  --attribute name:string:required:public \
  --attribute type:atom:required:public \
  --attribute frequency:atom:required:public \
  --attribute amount:money:required:public \
  --attribute start_date:date:required:public \
  --attribute end_date:date:public \
  --attribute next_due_date:date:public \
  --attribute is_active:boolean:required:public \
  --attribute notes:string:public \
  --relationship belongs_to:user:Zolt.Accounts.User:required \
  --relationship belongs_to:account:Zolt.Finance.Account \
  --relationship belongs_to:category:Zolt.Finance.Category \
  --default-actions read \
  --timestamps \
  --extend postgres

# NOTE — atom constraints:
#
#   attribute :type, :atom do
#     constraints one_of: [:income, :expense]
#     allow_nil? false
#   end
#
#   attribute :frequency, :atom do
#     constraints one_of: [:daily, :weekly, :biweekly, :monthly,
#                          :quarterly, :annual, :irregular]
#     allow_nil? false
#   end


# ── 6. DEBTS ────────────────────────────────────────────────
mix ash.gen.resource Zolt.Finance.Debt \
  --uuid-primary-key id \
  --attribute name:string:required:public \
  --attribute type:atom:required:public \
  --attribute original_amount:money:required:public \
  --attribute current_balance:money:required:public \
  --attribute interest_rate:decimal:required:public \
  --attribute interest_type:atom:required:public \
  --attribute minimum_payment:money:public \
  --attribute due_date:date:public \
  --attribute next_payment_date:date:public \
  --attribute is_active:boolean:required:public \
  --attribute notes:string:public \
  --relationship belongs_to:user:Zolt.Accounts.User:required \
  --relationship belongs_to:account:Zolt.Finance.Account \
  --default-actions read \
  --timestamps \
  --extend postgres

# NOTE — atom constraints:
#
#   attribute :type, :atom do
#     constraints one_of: [:credit_card, :personal_loan, :student_loan,
#                          :auto_loan, :mortgage, :medical, :informal, :other]
#   end
#
#   attribute :interest_type, :atom do
#     constraints one_of: [:fixed, :variable]
#   end
#
#   validate numericality(:interest_rate, greater_than_or_equal_to: 0)


# ── 7. DEBT PAYMENTS ─────────────────────────────────────────
mix ash.gen.resource Zolt.Finance.DebtPayment \
  --uuid-primary-key id \
  --attribute principal_paid:money:required:public \
  --attribute interest_paid:money:required:public \
  --attribute payment_date:date:required:public \
  --attribute balance_after:money:public \
  --attribute notes:string:public \
  --relationship belongs_to:debt:Zolt.Finance.Debt:required \
  --relationship belongs_to:transaction:Zolt.Finance.Transaction \
  --default-actions read \
  --timestamps \
  --extend postgres


# ============================================================
#  AFTER RUNNING ALL GENERATORS
# ============================================================
#
#  mix ash.codegen initial_finance_schema
#  mix ash.migrate
#
#  Summary of manual additions:
#
#   User           → downcase email in create/update actions
#                  → unique_email identity
#   Account        → atom constraints on :type
#                  → default balance to Money.new(0, "USD")
#   Category       → system/user_id mutual exclusion validation
#   Transaction    → self-ref belongs_to :transfer_peer
#                  → transfer_peer_id validation
#                  → non-zero amount validation
#   RecurringItem  → atom constraints on :type and :frequency
#   Debt           → atom constraints on :type and :interest_type
#                  → non-negative interest_rate validation
