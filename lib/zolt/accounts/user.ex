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

    strategies do
      github do
        client_id Zolt.Secrets
        client_secret Zolt.Secrets
        redirect_uri Zolt.Secrets
      end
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

    create :register_with_github do
      argument :user_info, :map, allow_nil?: false
      argument :oauth_tokens, :map, allow_nil?: false

      upsert? true
      upsert_identity :unique_email

      change AshAuthentication.GenerateTokenChange

      change fn changeset, _ ->
        user_info = Ash.Changeset.get_argument(changeset, :user_info)

        changeset
        |> Ash.Changeset.change_attribute(
          :email,
          user_info["email"] |> to_string() |> String.downcase()
        )
        |> Ash.Changeset.change_new_attribute(:full_name, user_info["name"])
        |> Ash.Changeset.change_new_attribute(:default_currency, "USD")
        |> Ash.Changeset.change_new_attribute(:timezone, "UTC")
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

  policies do
    # Allow AshAuthentication to call its own actions (sign-in, register, token checks, etc.)
    # without this, the authorizer blocks OAuth2 callbacks and produces a generic failure.
    bypass AshAuthentication.Checks.AshAuthenticationInteraction do
      authorize_if always()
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
      default "USD"
      public? true
    end

    attribute :timezone, :string do
      allow_nil? false
      default "UTC"
      public? true
    end

    timestamps()
  end

  identities do
    identity :unique_email, [:email]
  end
end
