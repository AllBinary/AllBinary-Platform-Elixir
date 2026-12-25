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
# package org.allbinary.game.input.motion.action

defmodule GameKeyCompleteMotionGestureInputEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CompleteMotionGestureInputEvent
  def jinterfaces(), do: [GameKeyEventSourceInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setGameKeyEvent), do: GameKeyEvent
  def jparam_type(:jm_setGameKey), do: GameKey
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gameKey, nil)
    JR.put(this, :gameKeyEvent, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :gameKey, GameKey.jstatic_NULL_GAME_KEY())
        JR.rput(this, :gameKeyEvent, GameKeyEvent.jstatic_NONE())
    nil
  end


  def jnew(p_name, p_motionGestureInput, p_inputToGameKeyMapping) when (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_motionGestureInput, p_inputToGameKeyMapping)
    this
  end

  def jinit(this, p_name, p_motionGestureInput, p_inputToGameKeyMapping) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CompleteMotionGestureInputEvent.jinit(this, p_name, p_motionGestureInput)
        GameKeyCompleteMotionGestureInputEvent.jinitfields(this)
    end)
  end


  def jm_getSourceId(this) do
    _ = this
    0
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setGameKeyEvent(this, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :gameKeyEvent, p_gameKeyEvent)
    end)
  end


  def jm_getGameKeyEvent(this) do
    _ = this
    JR.get(this, :gameKeyEvent)
  end


  def jm_setGameKey(this, p_gameKey) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :gameKey, p_gameKey)
    end)
  end


  def jm_getGameKey(this) do
    _ = this
    JR.get(this, :gameKey)
  end
end


