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
# package org.allbinary.game

defmodule GameStrings do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> GameStrings.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :PROCESS_TICK, nil)
    JR.put(this, :ON_GAME_INITIALIZED, nil)
    JR.put(this, :UPDATESURFACE, nil)
    JR.put(this, :ON_SET_DISPLAYABLE, nil)
    JR.put(this, :UNPAUSE, nil)
    JR.put(this, :TOGGLE_MENU, nil)
    JR.put(this, :SET_GAME_OVER, nil)
    JR.put(this, :GAME_STATE, nil)
    JR.put(this, :SET_GAME_STATE, nil)
    JR.put(this, :STOP_GAME_CANVAS_RUNNABLE_INTERFACE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :PROCESS_TICK, "processTick")
        JR.put(this, :ON_GAME_INITIALIZED, "onGameInitialized")
        JR.put(this, :UPDATESURFACE, "updateSurface")
        JR.put(this, :ON_SET_DISPLAYABLE, "onSetDisplayable")
        JR.put(this, :UNPAUSE, "unPause")
        JR.put(this, :TOGGLE_MENU, "toggleMenu")
        JR.put(this, :SET_GAME_OVER, "setGameOver")
        JR.put(this, :GAME_STATE, "Game State: ")
        JR.put(this, :SET_GAME_STATE, "setGameState")
        JR.put(this, :STOP_GAME_CANVAS_RUNNABLE_INTERFACE, "stopGameCanvasRunnableInterface")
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


  def jm_getInstance() do
    GameStrings.jstatic_instance()
  end
end


