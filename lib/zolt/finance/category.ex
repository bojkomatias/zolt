defmodule Zolt.Finance.Category do
  use Ash.Resource, otp_app: :zolt, domain: Zolt.Finance, data_layer: AshPostgres.DataLayer

  postgres do
    table "categories"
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

    attribute :color, :string do
      public? true
    end

    attribute :icon, :string do
      public? true
    end

    attribute :is_system, :boolean do
      allow_nil? false
      public? true
    end

    attribute :is_income, :boolean do
      allow_nil? false
      public? true
    end

    timestamps()
  end

  relationships do
    belongs_to :user, Zolt.Accounts.User
  end

  validations do
    validate fn changeset, _ ->
      is_sys = Ash.Changeset.get_attribute(changeset, :is_system)
      user   = Ash.Changeset.get_attribute(changeset, :user_id)

      if is_sys && user do
        {:error, field: :user_id, message: "must be nil for system categories"}
      else
        :ok
      end
    end
  end
end
