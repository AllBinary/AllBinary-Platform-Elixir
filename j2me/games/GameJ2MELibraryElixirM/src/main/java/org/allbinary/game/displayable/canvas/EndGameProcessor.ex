#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

defmodule EndGameProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: Processor
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gameStateFactory, nil)
    JR.put(this, :gameCanvas, nil)
    JR.put(this, :WAIT, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :gameStateFactory, GameStateFactory.jm_getInstance())
        
        JR.put(this, :WAIT, 5000)
    nil
  end


  def jnew(p_gameCanvas) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameCanvas)
    this
  end

  def jinit(this, p_gameCanvas) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      Processor.jinit(this)
      jinitfields(this)
        JR.rput(this, :gameCanvas, p_gameCanvas)
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.get(this, :gameCanvas), :jm_isHighScoreSubmitted, []) do
            if JR.call(JR.call(JR.get(this, :gameCanvas), :jm_getGameStateTimeHelper, []), :jm_isElapsedTNT, [JR.get(this, :WAIT)]) do
                if (JR.call(JR.get(this, :gameCanvas), :jm_getGameState, []) == JR.get(JR.get(this, :gameStateFactory), :SHOW_END_RESULT_GAME_STATE)) do
                    l_highScoresBase = JR.get(JR.get(this, :gameCanvas), :highScoresHelper)
                    l_highScores = JR.call(l_highScoresBase, :jm_getSelectedHighScores, [])
                    if (l_highScores != NullHighScoresSingletonFactory.jm_getInstance()) do
                        JR.call(l_highScoresBase, :jm_selectHighScores, [])
                        JR.call(JR.call(JR.get(this, :gameCanvas), :jm_getRealHighScoresPaintable, []), :jm_setHighScores, [l_highScores])
                        JR.call(JR.get(this, :gameCanvas), :jm_setGameState, [JR.get(JR.get(this, :gameStateFactory), :SHOW_HIGH_SCORE_GAME_STATE)])
                        JR.call(JR.get(this, :gameCanvas), :jm_setHighScoresPaintable, [JR.call(JR.get(this, :gameCanvas), :jm_getRealHighScoresPaintable, [])])
                    end
                else
                    if (JR.call(JR.get(this, :gameCanvas), :jm_getGameState, []) == JR.get(JR.get(this, :gameStateFactory), :SHOW_HIGH_SCORE_GAME_STATE)) do
                    JR.call(JR.get(this, :gameCanvas), :jm_setGameState, [JR.get(JR.get(this, :gameStateFactory), :SHOW_END_RESULT_GAME_STATE)])
                    JR.call(JR.get(this, :gameCanvas), :jm_setHighScoresPaintable, [NullPaintable.jm_getInstance()])
                end
                end
            end
        end
    end)
  end
end


