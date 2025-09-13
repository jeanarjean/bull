defmodule Bull.Repo do
  use Ecto.Repo,
    otp_app: :bull,
    adapter: Ecto.Adapters.Postgres
end
