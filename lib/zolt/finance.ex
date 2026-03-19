defmodule Zolt.Finance do
  use Ash.Domain,
    otp_app: :zolt

  resources do
    resource Zolt.Finance.Account
    resource Zolt.Finance.Category
    resource Zolt.Finance.Transaction
    resource Zolt.Finance.RecurringItem
    resource Zolt.Finance.Debt
    resource Zolt.Finance.DebtPayment
  end
end
