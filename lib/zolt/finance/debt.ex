defmodule Zolt.Finance.Debt do
  use Ash.Resource, otp_app: :zolt, domain: Zolt.Finance, data_layer: AshPostgres.DataLayer

  postgres do
    table "debts"
    repo Zolt.Repo
  end

  actions do
    defaults [:read]
  end

  attributes do
    uuid_primary_key :id

    attribute :name, :string do
      allow_nil? false
      public? true
    end

    attribute :type, :atom do
      constraints one_of: [:credit_card, :personal_loan, :student_loan,
                           :auto_loan, :mortgage, :medical, :informal, :other]
      allow_nil? false
      public? true
    end

    attribute :original_amount, :money do
      allow_nil? false
      public? true
    end

    attribute :current_balance, :money do
      allow_nil? false
      public? true
    end

    attribute :interest_rate, :decimal do
      allow_nil? false
      public? true
    end

    attribute :interest_type, :atom do
      constraints one_of: [:fixed, :variable]
      allow_nil? false
      public? true
    end

    attribute :minimum_payment, :money do
      public? true
    end

    attribute :due_date, :date do
      public? true
    end

    attribute :next_payment_date, :date do
      public? true
    end

    attribute :is_active, :boolean do
      allow_nil? false
      public? true
    end

    attribute :notes, :string do
      public? true
    end

    timestamps()
  end

  relationships do
    belongs_to :user, Zolt.Accounts.User do
      allow_nil? false
    end

    belongs_to :account, Zolt.Finance.Account
  end

  validations do
    validate numericality(:interest_rate, greater_than_or_equal_to: 0)
  end
end
