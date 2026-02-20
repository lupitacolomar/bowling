defmodule Bowling do

  #CASO BASEEE
  def score([]), do: 0

  # el ultimo d los ultimos frames
  def score([[f, s, t]]) do
    val(f) + val(s) + val(t)
  end

  # CASO STRIKE
  def score([[10 | _], [f, s | _losdemas] = frameSig | others]) do
    # si el segundo tiro s es nil, buscamos en el siguiente frame
    bonus_s = if s == nil, do: hd(hd(others)), else: s

    # pasamos 'frameSig' completo en lugar de usar '_'
    10 + val(f) + val(bonus_s) + score([frameSig | others])
  end

  # CASO SPARE
  def score([[f, s | _] | others]) when f + s == 10 and others != [] do
    10 + val(hd(hd(others))) + score(others)
  end

  # FRAME DE 2 TIROS
  def score([[f, s | _]]), do: val(f) + val(s)

  # CASO NORMAL
  def score([[f, s | _] | others]) do
    val(f) + val(s) + score(others)
  end

  # mi salvación
  def val(nil), do: 0
  def val(n), do: n

end

 # def score([frame|rest]) do
    #first = hd(frame)
    #second = hd(tl(frame))
    #first + second + score(rest)
 # end
