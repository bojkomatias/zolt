defmodule Zolt.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      ZoltWeb.Telemetry,
      Zolt.Repo,
      {DNSCluster, query: Application.get_env(:zolt, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Zolt.PubSub},
      # Start a worker by calling: Zolt.Worker.start_link(arg)
      # {Zolt.Worker, arg},
      # Start to serve requests, typically the last entry
      ZoltWeb.Endpoint,
      {AshAuthentication.Supervisor, [otp_app: :zolt]}
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Zolt.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    ZoltWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
