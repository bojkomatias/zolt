defmodule Zolt.Secrets do
  use AshAuthentication.Secret

  def secret_for(
        [:authentication, :tokens, :signing_secret],
        Zolt.Accounts.User,
        _opts,
        _context
      ) do
    Application.fetch_env(:zolt, :token_signing_secret)
  end

  def secret_for(
        [:authentication, :strategies, :github, :client_id],
        Zolt.Accounts.User,
        _opts,
        _context
      ) do
    get_config(:client_id)
  end

  def secret_for(
        [:authentication, :strategies, :github, :client_secret],
        Zolt.Accounts.User,
        _opts,
        _context
      ) do
    get_config(:client_secret)
  end

  def secret_for(
        [:authentication, :strategies, :github, :redirect_uri],
        Zolt.Accounts.User,
        _opts,
        _context
      ) do
    get_config(:redirect_uri)
  end

  defp get_config(key) do
    :zolt
    |> Application.get_env(:github, [])
    |> Keyword.fetch(key)
  end
end
