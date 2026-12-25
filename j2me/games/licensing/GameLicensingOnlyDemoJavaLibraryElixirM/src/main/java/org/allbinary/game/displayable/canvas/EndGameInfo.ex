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

defmodule EndGameInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setGameOverStr), do: String
  def jparam_type(:jm_setWinStr), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :NORMAL_GAME_OVER_WIN, nil)
    JR.put(this, :TEASER_DEMO_GAME_END_LAST_LEVEL, nil)
    JR.put(this, :TEASER_DEMO_GAME_END, nil)
    JR.put(this, :gameOverStr, nil)
    JR.put(this, :winStr, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :NORMAL_GAME_OVER_WIN, "You Won")
        JR.rput(this, :TEASER_DEMO_GAME_END_LAST_LEVEL, "End of Demo.")
        JR.rput(this, :TEASER_DEMO_GAME_END, "Demo Game Over.")
        JR.rput(this, :gameOverStr, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        JR.rput(this, :winStr, JR.get(this, :gameOverStr))
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_update(this, p_gameInfo, p_myCanvas) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(p_gameInfo, :jm_isLastLevel, []) do
            JR.call(this, :jm_setWinStr, [JR.get(this, :TEASER_DEMO_GAME_END_LAST_LEVEL)])
            JR.call(this, :jm_setGameOverStr, [JR.get(this, :TEASER_DEMO_GAME_END_LAST_LEVEL)])
        else
            JR.call(this, :jm_setWinStr, [JR.get(this, :NORMAL_GAME_OVER_WIN)])
            JR.call(this, :jm_setGameOverStr, [JR.get(this, :TEASER_DEMO_GAME_END)])
        end
    end)
  end


  def jm_getGameOverStr(this) do
    _ = this
    JR.get(this, :gameOverStr)
  end


  def jm_setGameOverStr(this, p_gameOverStr) when (is_binary(p_gameOverStr) or is_nil(p_gameOverStr)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :gameOverStr, p_gameOverStr)
    end)
  end


  def jm_getWinStr(this) do
    _ = this
    JR.get(this, :winStr)
  end


  def jm_setWinStr(this, p_winStr) when (is_binary(p_winStr) or is_nil(p_winStr)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :winStr, p_winStr)
    end)
  end
end


