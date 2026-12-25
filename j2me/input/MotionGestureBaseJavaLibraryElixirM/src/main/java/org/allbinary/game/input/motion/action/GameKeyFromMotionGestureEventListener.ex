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

defmodule GameKeyFromMotionGestureEventListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CompleteMotionGestureInputEventListener
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onCompleteMotionGestureInputEvent), do: CompleteMotionGestureInputEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :previousGameKeyEvent, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :previousGameKeyEvent, GameKeyEvent.jstatic_NONE())
    nil
  end

  def jinit(this) do
    CompleteMotionGestureInputEventListener.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onCompleteMotionGestureInputEvent(this, p_completeMotionGestureInputEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_gameKeyCompleteMotionGestureInputEvent = p_completeMotionGestureInputEvent
            l_gameKeyEvent = JR.call(l_gameKeyCompleteMotionGestureInputEvent, :jm_getGameKeyEvent, [])
            if (l_gameKeyEvent != JR.get(this, :previousGameKeyEvent)) do
                if (JR.get(this, :previousGameKeyEvent) != GameKeyEvent.jstatic_NONE()) do
                    JR.call(UpGameKeyEventHandler.jm_getInstance(), :jm_fireEvent, [JR.get(this, :previousGameKeyEvent)])
                end
                JR.rput(this, :previousGameKeyEvent, l_gameKeyEvent)
                if ((l_gameKeyEvent != nil) && (l_gameKeyEvent != GameKeyEvent.jstatic_NONE())) do
                    JR.call(DownGameKeyEventHandler.jm_getInstance(), :jm_fireEvent, [l_gameKeyEvent])
                end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "onCompleteMotionGestureInputEvent", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


