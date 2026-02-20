defmodule Bowling do

  def score([]), do: 0

  # solo activada cuando primer frame es strike
  def score([[10|_], [f,s]|others]) do #10 pq el primer frame empieza con 10 (strike). “Si el primer frame empieza con 10, y lo demás no me importa”
    #_ es lo que venga dspues. que i dont care
    #others es el resto the los frames
    10 + f + s + score([[f,s]|others])
  end

  #f es primer tiro, s es segundo tiro. cuando f + s == 10, aka cuando exista spare
  def score([[f,s|_]|others])
    when f + s == 10,
    do: f+ s +  hd(hd(others)) + score(others)

    #sumar tiros. sin strike ni spare.
  def score([[f,s|_]|others]), do:  f + s + score(others)

  def score([frame|rest]) do
    first = hd(frame)
    second = hd(tl(frame))
    first + second + score(rest)
  end
end
