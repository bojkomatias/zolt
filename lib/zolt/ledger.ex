defmodule Zolt.Ledger do
  use Ash.Domain,
    otp_app: :zolt

  resources do
    resource Zolt.Ledger.Account
    resource Zolt.Ledger.Balance
    resource Zolt.Ledger.Transfer
  end
end
