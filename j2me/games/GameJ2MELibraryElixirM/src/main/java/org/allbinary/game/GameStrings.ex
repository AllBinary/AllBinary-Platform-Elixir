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

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(GameStrings.jnew()) end)
    end)
    nil
  end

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
        JR.rput(this, :PROCESS_TICK, "processTick")
        JR.rput(this, :ON_GAME_INITIALIZED, "onGameInitialized")
        JR.rput(this, :UPDATESURFACE, "updateSurface")
        JR.rput(this, :ON_SET_DISPLAYABLE, "onSetDisplayable")
        JR.rput(this, :UNPAUSE, "unPause")
        JR.rput(this, :TOGGLE_MENU, "toggleMenu")
        JR.rput(this, :SET_GAME_OVER, "setGameOver")
        JR.rput(this, :GAME_STATE, "Game State: ")
        JR.rput(this, :SET_GAME_STATE, "setGameState")
        JR.rput(this, :STOP_GAME_CANVAS_RUNNABLE_INTERFACE, "stopGameCanvasRunnableInterface")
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
    JR.class_init(__MODULE__)
    GameStrings.jstatic_instance()
  end
end


