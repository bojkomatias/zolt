defmodule Zolt.Finance.Transaction do
  use Ash.Resource, otp_app: :zolt, domain: Zolt.Finance, data_layer: AshPostgres.DataLayer

  postgres do
    table "transactions"
    repo Zolt.Repo
  end

  actions do
    defaults [:read]
  end

  attributes do
    uuid_primary_key :id

    attribute :amount, :money do
      allow_nil? false
      public? true
    end

    attribute :transaction_date, :date do
      allow_nil? false
      public? true
    end

    attribute :description, :string do
      allow_nil? false
      public? true
    end

    attribute :notes, :string do
      public? true
    end

    attribute :is_transfer, :boolean do
      allow_nil? false
      public? true
    end

    timestamps()
  end

  relationships do
    belongs_to :account, Zolt.Finance.Account do
      allow_nil? false
    end

    belongs_to :category, Zolt.Finance.Category

    belongs_to :transfer_peer, Zolt.Finance.Transaction do
      allow_nil? true
      attribute_writable? true
    end
  end

  validations do
    validate fn changeset, _ ->
      peer = Ash.Changeset.get_attribute(changeset, :transfer_peer_id)
      is_t = Ash.Changeset.get_attribute(changeset, :is_transfer)

      if peer && !is_t do
        {:error, field: :transfer_peer_id, message: "only valid when is_transfer is true"}
      else
        :ok
      end
    end

    validate fn changeset, _ ->
      case Ash.Changeset.get_attribute(changeset, :amount) do
        %Money{amount: a} ->
          if Decimal.equal?(a, 0) do
            {:error, field: :amount, message: "cannot be zero"}
          else
            :ok
          end

        _ ->
          :ok
      end
    end
  end
end
