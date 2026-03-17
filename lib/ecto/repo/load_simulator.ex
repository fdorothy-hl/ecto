defmodule Ecto.Repo.LoadSimulator do
  @moduledoc false

  @doc """
  Sleeps for a random duration between `:min_delay_ms` and `:max_delay_ms`
  if load simulation is enabled via application env.

  Configure in your app config:

      config :ecto, :load_simulator,
        enabled: true,
        min_delay_ms: 50,
        max_delay_ms: 500
  """
  def maybe_delay do
    case Application.get_env(:ecto, :load_simulator) do
      config when is_list(config) ->
        if Keyword.get(config, :enabled, false) do
          min_ms = Keyword.get(config, :min_delay_ms, 0)
          max_ms = Keyword.get(config, :max_delay_ms, 0)
          delay = random_delay(min_ms, max_ms)
          if delay > 0, do: :timer.sleep(delay)
        end

      _ ->
        :ok
    end
  end

  defp random_delay(min, max) when max > min, do: min + :rand.uniform(max - min + 1) - 1
  defp random_delay(min, _max), do: min
end
