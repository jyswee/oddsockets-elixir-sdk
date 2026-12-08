defmodule OddSockets.Error do
  @moduledoc """
  Exception module for OddSockets SDK errors.
  """

  defexception [:message]

  @type t :: %__MODULE__{message: String.t()}

  @doc """
  Create a new OddSockets error with the given message.
  """
  def exception(message) when is_binary(message) do
    %__MODULE__{message: message}
  end

  def exception(opts) when is_list(opts) do
    message = Keyword.get(opts, :message, "OddSockets error")
    %__MODULE__{message: message}
  end
end

defmodule OddSockets.TokenRetryAfterError do
  @moduledoc """
  Raised by a `token_provider` to tell the client WHEN to retry a failed
  mint (e.g. from an HTTP 429 Retry-After header), instead of the default
  30s backoff. (FEAT-2026-1004-0110)
  """

  defexception [:message, :retry_after_seconds]

  @type t :: %__MODULE__{message: String.t() | nil, retry_after_seconds: number() | nil}
end
