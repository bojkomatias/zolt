defmodule Zolt.Finance.RecurringItem do
  use Ash.Resource, otp_app: :zolt, domain: Zolt.Finance, data_layer: AshPostgres.DataLayer

  postgres do
    table "recurring_items"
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
      constraints one_of: [:income, :expense]
      allow_nil? false
      public? true
    end

    attribute :frequency, :atom do
      constraints one_of: [:daily, :weekly, :biweekly, :monthly,
                           :quarterly, :annual, :irregular]
      allow_nil? false
      public? true
    end

    attribute :amount, :money do
      allow_nil? false
      public? true
    end

    attribute :start_date, :date do
      allow_nil? false
      public? true
    end

    attribute :end_date, :date do
      public? true
    end

    attribute :next_due_date, :date do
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
    belongs_to :category, Zolt.Finance.Category
  end
end
