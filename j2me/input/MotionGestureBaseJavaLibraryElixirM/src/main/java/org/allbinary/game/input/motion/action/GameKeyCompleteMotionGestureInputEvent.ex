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
    JR.put(this, :gameKeyEventFactory, nil)
    JR.put(this, :SOURCE_ID, 0)
    JR.put(this, :gameKey, nil)
    JR.put(this, :gameKeyEvent, nil)
    JR.put(this, :inputToGameKeyMapping, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :gameKeyEventFactory, GameKeyEventFactory.jm_getInstance())
        JR.put(this, :SOURCE_ID, JR.get(JR.get(this, :gameKeyEventFactory), :MOTION_GESTURE_SOURCE_ID))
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
        JR.rput(this, :inputToGameKeyMapping, p_inputToGameKeyMapping)
        JR.call(GameKeyCompleteMotionGestureInputEventFactory.jm_getInstance(), :jm_add, [this])
        JR.call(this, :jm_update, [])
    end)
  end


  def jm_getSourceId(this) do
    _ = this
    JR.get(this, :SOURCE_ID)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(this, :jm_setGameKey, [JR.call(JR.get(this, :inputToGameKeyMapping), :jm_getInstance, [JR.call(JR.call(this, :jm_getMotionGestureInput, []), :jm_getId, [])])])
            JR.call(this, :jm_setGameKeyEvent, [JR.call(JR.get(this, :gameKeyEventFactory), :jm_getInstanceForInput, [this, JR.call(this, :jm_getGameKey, [])])])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :UPDATE), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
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


