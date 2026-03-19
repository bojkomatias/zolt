defmodule Zolt.Finance.DebtPayment do
  use Ash.Resource, otp_app: :zolt, domain: Zolt.Finance, data_layer: AshPostgres.DataLayer

  postgres do
    table "debt_payments"
    repo Zolt.Repo
  end

  actions do
    defaults [:read]
  end

  attributes do
    uuid_primary_key :id

    attribute :principal_paid, :money do
      allow_nil? false
      public? true
    end

    attribute :interest_paid, :money do
      allow_nil? false
      public? true
    end

    attribute :payment_date, :date do
      allow_nil? false
      public? true
    end

    attribute :balance_after, :money do
      public? true
    end

    attribute :notes, :string do
      public? true
    end

    timestamps()
  end

  relationships do
    belongs_to :debt, Zolt.Finance.Debt do
      allow_nil? false
    end

    belongs_to :transaction, Zolt.Finance.Transaction
  end
end
