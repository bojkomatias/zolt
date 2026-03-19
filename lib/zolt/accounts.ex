defmodule Zolt.Accounts do
  use Ash.Domain,
    otp_app: :zolt

  resources do
    resource Zolt.Accounts.User
  end
end
