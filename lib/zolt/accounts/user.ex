defmodule Zolt.Accounts.User do
  use Ash.Resource, otp_app: :zolt, domain: Zolt.Accounts, data_layer: AshPostgres.DataLayer

  postgres do
    table "users"
    repo Zolt.Repo
  end

  actions do
    defaults [:read]

    create :register do
      change fn changeset, _ ->
        Ash.Changeset.update_change(changeset, :email, &String.downcase/1)
      end
    end

    update :update do
      require_atomic? false

      change fn changeset, _ ->
        Ash.Changeset.update_change(changeset, :email, &String.downcase/1)
      end
    end
  end

  attributes do
    uuid_primary_key :id

    attribute :email, :string do
      allow_nil? false
      public? true
    end

    attribute :full_name, :string do
      public? true
    end

    attribute :default_currency, :string do
      allow_nil? false
      public? true
    end

    attribute :timezone, :string do
      allow_nil? false
      public? true
    end

    timestamps()
  end

  identities do
    identity :unique_email, [:email]
  end
end
