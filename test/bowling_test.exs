#use the command mix test to run the test
  #gutter game
  defmodule BowlingTest do #definir modulo "BowlingTest"
  use ExUnit.Case #para poder usar test

  test "gutter game" do # test llamado gutter game
    game = List.duplicate([0, 0], 9) ++ [[0, 0, nil]] #var game. se duplica la lista [0,0] 9 veces y se concatena
    # lista [0,0,nil] esto pq cada frame tiene 2 tiros y el frame final 3 tiros a veces lol
    assert Bowling.score(game) == 0 #assert checa que lo de la derecha se verifique, en este case, que la funcion score de modulo Bowling
    # con parametro game sea 0.
  end

  test "'all ones' game" do
    game = List.duplicate([1, 1], 9) ++ [[1, 1, nil]]
    assert Bowling.score(game) == 20
  end

  test "one spare" do
    game = [[5,5],[3,0]] ++ List.duplicate([0, 0], 7) ++ [[0, 0, nil]]
    assert Bowling.score(game) == 16
  end

  test "one strike" do
    game = [[10,nil],[3,4]] ++ List.duplicate([0, 0], 7) ++ [[0, 0, nil]]
    assert Bowling.score(game) == 24
  end

  test "perfect game" do
    game = List.duplicate([10,nil], 9) ++ [[10,10,10]]
    assert Bowling.score(game) == 300
  end

end
