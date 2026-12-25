# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

defmodule NullGameCanvasRunnable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [GameCanvasRunnableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_initCommands), do: CommandListener
  def jparam_type(:jm_setLoadStateHashtable), do: ABHashtable
  def jparam_type(:jm_setGameState), do: GameState
  def jparam_type(:jm_itemStateChanged), do: MidpItem
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(:jm_setThread), do: J.Thread
  def jparam_type(_), do: nil

def jstatic_NULL_GAME_CANVAS_RUNNABLE(), do: JR.static_get(__MODULE__, :NULL_GAME_CANVAS_RUNNABLE, fn -> nil end)
  def jstatic_set_NULL_GAME_CANVAS_RUNNABLE(value), do: JR.static_put(__MODULE__, :NULL_GAME_CANVAS_RUNNABLE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_GAME_CANVAS_RUNNABLE, fn -> jstatic_set_NULL_GAME_CANVAS_RUNNABLE(NullGameCanvasRunnable.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :gameStateFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :gameStateFactory, GameStateFactory.jm_getInstance())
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


  def jm_getTitle(this) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end


  def jm_isInitialized(this) do
    _ = this
    false
  end


  def jm_isPaused(this) do
    _ = this
    false
  end


  def jm_unPause(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_pause(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isHighScoreSubmitted(this) do
    _ = this
    false
  end


  def jm_setHighScoreSubmitted(this, p_highScoreSubmitted) when is_boolean(p_highScoreSubmitted) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_processGameOver(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isGameOver(this) do
    _ = this
    false
  end


  def jm_initCommands(this, p_cmdListener) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getCurrentStateHashtable(this) do
    _ = this
    JR.get(StdUtil.jm_getInstance(), :NULL_TABLE)
  end


  def jm_getLoadStateHashtable(this) do
    _ = this
    JR.get(StdUtil.jm_getInstance(), :NULL_TABLE)
  end


  def jm_setLoadStateHashtable(this, p_hashtable) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getType(this) do
    _ = this
    -1
  end


  def jm_setGameState(this, p_gameState) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getGameState(this) do
    _ = this
    JR.get(JR.get(this, :gameStateFactory), :NO_GAME_STATE)
  end


  def jm_itemStateChanged(this, p_item) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_isRunning(this) do
    _ = this
    false
  end


  def jm_setRunning(this, p_isRunning) when is_boolean(p_isRunning) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setThread(this, p_thread) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


