defmodule Zolt.Accounts.User do
  use Ash.Resource,
    otp_app: :zolt,
    domain: Zolt.Accounts,
    data_layer: AshPostgres.DataLayer,
    authorizers: [Ash.Policy.Authorizer],
    extensions: [AshAuthentication]

  authentication do
    add_ons do
      log_out_everywhere do
        apply_on_password_change? true
      end
    end

    tokens do
      enabled? true
      token_resource Zolt.Accounts.Token
      signing_secret Zolt.Secrets
      store_all_tokens? true
      require_token_presence_for_authentication? true
    end
  end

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

    read :get_by_subject do
      description "Get a user by the subject claim in a JWT"
      argument :subject, :string, allow_nil?: false
      get? true
      prepare AshAuthentication.Preparations.FilterBySubject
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
