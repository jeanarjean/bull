defmodule Bull.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      BullWeb.Telemetry,
      Bull.Repo,
      {DNSCluster, query: Application.get_env(:bull, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Bull.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: Bull.Finch},
      # Start a worker by calling: Bull.Worker.start_link(arg)
      # {Bull.Worker, arg},
      # Start to serve requests, typically the last entry
      BullWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Bull.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    BullWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
