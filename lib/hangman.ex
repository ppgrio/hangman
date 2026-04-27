defmodule Hangman do
  def score_guess({secret, correct, wrong, life}, guess) do
    cond do
      life<=0 ->
        {secret, correct , wrong, life}
      String.contains?(wrong,guess)->
        {secret, correct , wrong, life}
      String.contains?(correct,guess)->
        {secret, correct , wrong, life}
      not String.contains?(secret,guess) ->
        {secret, correct , wrong <> guess, life-1}
      true ->
        {secret, correct <> guess, wrong, life}
    end
  end
  def format_feedback({secret, correct, _wrong, _life}) do
    original = String.graphemes(secret)
    correctos = String.graphemes(correct)
    parametro = Enum.filter(original,fn x -> x not in correctos end)
    String.replace(secret,parametro,"-")
  end
end
