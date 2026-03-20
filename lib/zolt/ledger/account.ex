defmodule Zolt.Ledger.Account do
  use Ash.Resource,
    domain: Elixir.Zolt.Ledger,
    data_layer: AshPostgres.DataLayer,
    extensions: [AshDoubleEntry.Account]

  account do
    transfer_resource Zolt.Ledger.Transfer
    balance_resource Zolt.Ledger.Balance
  end

  postgres do
    table "ledger_accounts"
    repo Zolt.Repo
  end

  actions do
    defaults [:read]

    create :open do
      accept [
        :identifier,
        :currency,
        :type,
        :name,
        :color,
        :icon,
        :is_active,
        :include_in_net_worth,
        :user_id
      ]
    end

    read :lock_accounts do
      # Used to lock accounts while doing ledger operations
      prepare {AshDoubleEntry.Account.Preparations.LockForUpdate, []}
    end

    read :for_user do
      argument :user_id, :uuid, allow_nil?: false
      filter expr(user_id == ^arg(:user_id) or is_nil(user_id))
    end

    read :assets_and_liabilities do
      argument :user_id, :uuid, allow_nil?: false

      filter expr(
               user_id == ^arg(:user_id) and
                 type in [:asset, :liability]
             )
    end
  end

  validations do
    validate fn changeset, _ ->
      type = Ash.Changeset.get_attribute(changeset, :type)
      net_worth = Ash.Changeset.get_attribute(changeset, :include_in_net_worth)

      if type in [:income, :expense] and net_worth == true do
        {:error, field: :include_in_net_worth, message: "must be false for virtual accounts"}
      else
        :ok
      end
    end
  end

  attributes do
    uuid_v7_primary_key :id

    attribute :identifier, :string do
      allow_nil? false
    end

    attribute :currency, :string do
      allow_nil? false
    end

    attribute :type, :atom do
      constraints one_of: [:asset, :liability, :income, :expense]
      allow_nil? false
    end

    attribute :name, :string do
      allow_nil? false
    end

    attribute :color, :string do
      # hex color for UI display e.g. "#22c55e"
    end

    attribute :icon, :string do
      # icon identifier string e.g. "shopping-cart"
    end

    attribute :is_active, :boolean do
      default true
      allow_nil? false
    end

    attribute :include_in_net_worth, :boolean do
      # false for income/expense virtual accounts
      default true
      allow_nil? false
    end

    timestamps()
  end

  relationships do
    has_many :balances, Zolt.Ledger.Balance do
      destination_attribute :account_id
    end

    belongs_to :user, Zolt.Accounts.User do
      # nil = system/virtual account shared across all users
      allow_nil? true
      attribute_writable? true
    end
  end

  calculations do
    calculate :balance_as_of_ulid, :money do
      calculation {AshDoubleEntry.Account.Calculations.BalanceAsOfUlid, resource: __MODULE__}

      argument :ulid, AshDoubleEntry.ULID do
        allow_nil? false
        allow_expr? true
      end
    end

    calculate :balance_as_of, :money do
      calculation {AshDoubleEntry.Account.Calculations.BalanceAsOf, resource: __MODULE__}

      argument :timestamp, :utc_datetime_usec do
        allow_nil? false
        allow_expr? true
        default &DateTime.utc_now/0
      end
    end
  end

  identities do
    identity :unique_identifier, [:identifier]
  end
end
