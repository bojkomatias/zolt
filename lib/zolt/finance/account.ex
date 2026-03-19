defmodule Zolt.Finance.Account do
  use Ash.Resource, otp_app: :zolt, domain: Zolt.Finance, data_layer: AshPostgres.DataLayer

  postgres do
    table "accounts"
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
      constraints one_of: [:checking, :savings, :credit, :loan,
                           :mortgage, :investment, :cash, :other]
      allow_nil? false
      public? true
    end

    attribute :balance, :money do
      allow_nil? false
      default Money.new(0, "USD")
      public? true
    end

    attribute :credit_limit, :money do
      public? true
    end

    attribute :is_active, :boolean do
      allow_nil? false
      public? true
    end

    attribute :include_in_net_worth, :boolean do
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
  end
end
