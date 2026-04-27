defmodule Hangman do
  def score_guess({secret, correct, wrong, life}, guess) do
    if String.contains?(secret,guess) do
      {secret, correct <> guess, wrong, life}
    else
      {secret, correct, wrong <> guess, life-1}
    end
  end
end
