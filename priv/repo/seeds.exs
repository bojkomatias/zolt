# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs

alias Zolt.Accounts.User
alias Zolt.Finance.{Account, Transaction}

today = Date.utc_today()
days_ago = fn n -> Date.add(today, -n) end
usd = fn amount -> Money.new(amount, "USD") end

IO.puts("\n⏳ Seeding database...")

# ── User 1: Alice Johnson ────────────────────────────────────────────────────

alice =
  Ash.Seed.seed!(User, %{
    email: "alice@example.com",
    full_name: "Alice Johnson",
    default_currency: "USD",
    timezone: "America/New_York"
  })

alice_checking =
  Ash.Seed.seed!(Account, %{
    user_id: alice.id,
    name: "Main Checking",
    type: :checking,
    balance: usd.(5_250),
    is_active: true,
    include_in_net_worth: true
  })

alice_savings =
  Ash.Seed.seed!(Account, %{
    user_id: alice.id,
    name: "Emergency Fund",
    type: :savings,
    balance: usd.(12_000),
    is_active: true,
    include_in_net_worth: true
  })

# Alice — checking transactions
Ash.Seed.seed!(Transaction, %{
  account_id: alice_checking.id,
  amount: usd.(3_500),
  transaction_date: days_ago.(14),
  description: "Monthly Salary",
  is_transfer: false
})

Ash.Seed.seed!(Transaction, %{
  account_id: alice_checking.id,
  amount: usd.(-1_500),
  transaction_date: days_ago.(13),
  description: "Rent Payment",
  is_transfer: false
})

Ash.Seed.seed!(Transaction, %{
  account_id: alice_checking.id,
  amount: usd.(-87),
  transaction_date: days_ago.(9),
  description: "Weekly Groceries",
  is_transfer: false
})

Ash.Seed.seed!(Transaction, %{
  account_id: alice_checking.id,
  amount: usd.(-16),
  transaction_date: days_ago.(6),
  description: "Netflix Subscription",
  is_transfer: false
})

# Alice — savings transactions
Ash.Seed.seed!(Transaction, %{
  account_id: alice_savings.id,
  amount: usd.(500),
  transaction_date: days_ago.(14),
  description: "Monthly Savings Transfer",
  is_transfer: false
})

IO.puts("   ✓ Alice Johnson — 2 accounts, 5 transactions")

# ── User 2: Bob Martinez ─────────────────────────────────────────────────────

bob =
  Ash.Seed.seed!(User, %{
    email: "bob@example.com",
    full_name: "Bob Martinez",
    default_currency: "USD",
    timezone: "America/Chicago"
  })

bob_checking =
  Ash.Seed.seed!(Account, %{
    user_id: bob.id,
    name: "Personal Checking",
    type: :checking,
    balance: usd.(2_430),
    is_active: true,
    include_in_net_worth: true
  })

bob_credit =
  Ash.Seed.seed!(Account, %{
    user_id: bob.id,
    name: "Visa Credit Card",
    type: :credit,
    balance: usd.(-820),
    credit_limit: usd.(5_000),
    is_active: true,
    include_in_net_worth: true
  })

# Bob — checking transactions
Ash.Seed.seed!(Transaction, %{
  account_id: bob_checking.id,
  amount: usd.(2_800),
  transaction_date: days_ago.(15),
  description: "Paycheck",
  is_transfer: false
})

Ash.Seed.seed!(Transaction, %{
  account_id: bob_checking.id,
  amount: usd.(-95),
  transaction_date: days_ago.(10),
  description: "Electric & Water Bill",
  is_transfer: false
})

# Bob — credit card transactions
Ash.Seed.seed!(Transaction, %{
  account_id: bob_credit.id,
  amount: usd.(-62),
  transaction_date: days_ago.(7),
  description: "Dinner at La Trattoria",
  is_transfer: false
})

Ash.Seed.seed!(Transaction, %{
  account_id: bob_credit.id,
  amount: usd.(-58),
  transaction_date: days_ago.(4),
  description: "Gas Station",
  is_transfer: false
})

Ash.Seed.seed!(Transaction, %{
  account_id: bob_credit.id,
  amount: usd.(-35),
  transaction_date: days_ago.(2),
  description: "Pharmacy",
  is_transfer: false
})

IO.puts("   ✓ Bob Martinez   — 2 accounts, 5 transactions")

IO.puts("""

✅ Seeding complete!
   Users:        2  (Alice Johnson, Bob Martinez)
   Accounts:     4  (checking, savings, checking, credit)
   Transactions: 10 (5 per user)
""")
