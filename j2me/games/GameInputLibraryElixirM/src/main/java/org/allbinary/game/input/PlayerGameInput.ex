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
# package org.allbinary.game.input

defmodule PlayerGameInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GameInput
  def jinterfaces(), do: [GameKeyEventListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onPressGameKeyEvent), do: GameKeyEvent
  def jparam_type(:jm_onDownGameKeyEvent), do: GameKeyEvent
  def jparam_type(:jm_onDownKeyEvent), do: GameKeyEvent
  def jparam_type(:jm_onDownKey), do: J.Integer
  def jparam_type(:jm_onUpGameKeyEvent), do: GameKeyEvent
  def jparam_type(:jm_onUpKeyEvent), do: J.Integer
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gameInputStrings, nil)
    JR.put(this, :playerInputId, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :gameInputStrings, GameInputStrings.jm_getInstance())
        
    nil
  end


  def jnew(p_gameKeyEventList, p_removalGameKeyEventList, p_playerInputId) when is_integer(p_playerInputId) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_gameKeyEventList, p_removalGameKeyEventList, p_playerInputId)
    this
  end

  def jinit(this, p_gameKeyEventList, p_removalGameKeyEventList, p_playerInputId) when is_integer(p_playerInputId) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GameInput.jinit(this, p_gameKeyEventList, p_removalGameKeyEventList)
        PlayerGameInput.jinitfields(this)
        JR.put(this, :playerInputId, p_playerInputId)
    end)
  end


  def jm_onPressGameKeyEvent(this, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(this, :jm_add, [p_gameKeyEvent])
            JR.call(this, :jm_addForRemoval, [p_gameKeyEvent])
        end)
    end)
  end


  def jm_onDownGameKeyEvent(this, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(this, :jm_add, [p_gameKeyEvent])
        end)
    end)
  end


  def jm_onDownKeyEvent(this, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(this, :jm_add, [p_gameKeyEvent])
            JR.call(this, :jm_addForRemoval, [p_gameKeyEvent])
        end)
    end)
  end


  def jm_onDownKey(this, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            PreLogUtil.jm_put(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START_LABEL)]), :jm_append, [JR.call(p_gameKeyEvent, :jm_toString, [])]), :jm_toString, []), this, JR.get(JR.get(this, :gameInputStrings), :ON_DOWN_GAME_KEY))
        end)
    end)
  end


  def jm_onUpGameKeyEvent(this, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            JR.call(this, :jm_addForRemoval, [p_gameKeyEvent])
        end)
    end)
  end


  def jm_onUpKeyEvent(this, p_gameKeyEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            nil
        end)
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_getPlayerInputId(this) do
    _ = this
    JR.get(this, :playerInputId)
  end
end


