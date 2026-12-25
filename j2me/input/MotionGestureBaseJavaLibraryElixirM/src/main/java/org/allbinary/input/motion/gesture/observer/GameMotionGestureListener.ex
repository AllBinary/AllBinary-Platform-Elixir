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
# package org.allbinary.input.motion.gesture.observer

defmodule GameMotionGestureListener do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [MotionGestureEventListener]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onUpMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onDownMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onLeftMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onRightMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onDiagonalDownRightMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onDiagonalDownLeftMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onDiagonalUpRightMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onDiagonalUpLeftMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onPressedMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_released), do: MotionGestureEvent
  def jparam_type(:jm_onScrolledMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(:jm_onMotionGestureEvent), do: MotionGestureEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :motionGestureCollection, nil)
    JR.put(this, :touchGestureCollection, nil)
    JR.put(this, :signed, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :motionGestureCollection, BasicArrayListD.jnew())
        JR.rput(this, :touchGestureCollection, BasicArrayListD.jnew())
        
    nil
  end


  def jnew(p_signed) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_signed)
    this
  end

  def jinit(this, p_signed) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.rput(this, :signed, p_signed)
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED), this)
    end)
  end


  def jm_onUpMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onMotionGestureEvent, [p_ev])
    end)
  end


  def jm_onDownMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onMotionGestureEvent, [p_ev])
    end)
  end


  def jm_onLeftMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onMotionGestureEvent, [p_ev])
    end)
  end


  def jm_onRightMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onMotionGestureEvent, [p_ev])
    end)
  end


  def jm_onDiagonalDownRightMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onMotionGestureEvent, [p_ev])
    end)
  end


  def jm_onDiagonalDownLeftMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onMotionGestureEvent, [p_ev])
    end)
  end


  def jm_onDiagonalUpRightMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onMotionGestureEvent, [p_ev])
    end)
  end


  def jm_onDiagonalUpLeftMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_onMotionGestureEvent, [p_ev])
    end)
  end


  def jm_onPressedMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :touchGestureCollection), :jm_add, [JR.call(p_ev, :jm_getMotionGesture, [])])
    end)
  end


  def jm_released(this, p_ev) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.get(this, :touchGestureCollection), :jm_add, [JR.call(p_ev, :jm_getMotionGesture, [])])
            JR.call(JR.get(this, :signed), :jm_onMotionGestureCompleted, [JR.get(this, :touchGestureCollection)])
            JR.call(JR.get(this, :touchGestureCollection), :jm_clear, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)])
            JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.call(p_ev, :jm_getMotionGesture, [])])])
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(l_stringBuffer, :jm_toString, []), this, "release", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_onScrolledMotionGestureEvent(this, p_motionGestureEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_onMotionGestureEvent(this, p_ev) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_motionGestureInput = JR.call(p_ev, :jm_getMotionGesture, [])
            if (l_motionGestureInput == JR.get(TouchMotionGestureFactory.jm_getInstance(), :PRESSED)) do
                JR.call(this, :jm_onPressedMotionGestureEvent, [p_ev])
            else
                if (l_motionGestureInput == JR.get(TouchMotionGestureFactory.jm_getInstance(), :RELEASED)) do
                JR.call(this, :jm_released, [p_ev])
            else
                JR.call(JR.get(this, :motionGestureCollection), :jm_add, [l_motionGestureInput])
                JR.call(JR.get(this, :signed), :jm_onMotionGestureCompleted, [JR.get(this, :motionGestureCollection)])
                JR.call(JR.get(this, :motionGestureCollection), :jm_clear, [])
                JR.call(JR.get(this, :touchGestureCollection), :jm_clear, [])
            end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonStrings), :EXCEPTION_LABEL)])
            JR.call(l_stringBuffer, :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.call(p_ev, :jm_getMotionGesture, [])])])
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.call(l_stringBuffer, :jm_toString, []), this, "onMotionGestureEvent", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


