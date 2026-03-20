defmodule Zolt.Ledger.Transfer do
  use Ash.Resource,
    domain: Elixir.Zolt.Ledger,
    data_layer: AshPostgres.DataLayer,
    extensions: [AshDoubleEntry.Transfer]

  transfer do
    account_resource Zolt.Ledger.Account
    balance_resource Zolt.Ledger.Balance
  end

  postgres do
    table "ledger_transfers"
    repo Zolt.Repo
  end

  actions do
    defaults [:read]

    create :transfer do
      accept [:amount, :timestamp, :from_account_id, :to_account_id, :description]
    end

    read :for_account do
      argument :account_id, :uuid, allow_nil?: false

      filter expr(
               from_account_id == ^arg(:account_id) or
                 to_account_id == ^arg(:account_id)
             )

      pagination keyset?: true, required?: false
    end

    read :for_user do
      argument :user_id, :uuid, allow_nil?: false

      filter expr(
               exists(from_account, user_id == ^arg(:user_id)) or
                 exists(to_account, user_id == ^arg(:user_id))
             )

      pagination keyset?: true, required?: false
    end
  end

  validations do
    validate fn changeset, _ ->
      from_id = Ash.Changeset.get_attribute(changeset, :from_account_id)
      to_id = Ash.Changeset.get_attribute(changeset, :to_account_id)

      if from_id == to_id do
        {:error, field: :to_account_id, message: "cannot transfer to the same account"}
      else
        :ok
      end
    end

    validate fn changeset, _ ->
      amount = Ash.Changeset.get_attribute(changeset, :amount)

      if amount && Money.negative?(amount) do
        {:error,
         field: :amount, message: "must be positive — direction is set by from/to accounts"}
      else
        :ok
      end
    end
  end

  attributes do
    attribute :id, AshDoubleEntry.ULID do
      primary_key? true
      allow_nil? false
      default &AshDoubleEntry.ULID.generate/0
    end

    attribute :amount, :money do
      allow_nil? false
    end

    attribute :description, :string do
      allow_nil? false
    end

    timestamps()
  end

  relationships do
    belongs_to :from_account, Zolt.Ledger.Account do
      attribute_writable? true
    end

    belongs_to :to_account, Zolt.Ledger.Account do
      attribute_writable? true
    end

    has_many :balances, Zolt.Ledger.Balance
  end
end
