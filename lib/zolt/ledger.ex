defmodule Zolt.Ledger do
  use Ash.Domain,
    otp_app: :zolt

  resources do
    resource Zolt.Ledger.Account do
      define :list_accounts, action: :for_user, args: [:user_id]
      define :get_account, action: :read, get_by: [:id]
    end

    resource Zolt.Ledger.Balance
    resource Zolt.Ledger.Transfer
  end
end
