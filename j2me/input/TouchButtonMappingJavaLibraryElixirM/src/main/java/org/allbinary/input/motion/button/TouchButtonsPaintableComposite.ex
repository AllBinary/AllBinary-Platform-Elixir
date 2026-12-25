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
# package org.allbinary.input.motion.button

defmodule TouchButtonsPaintableComposite do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: ProcessPaintable
  def jinterfaces(), do: [CompleteMotionGestureInputEventListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onCompleteMotionGestureInputEvent), do: CompleteMotionGestureInputEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :inputMappingInterface, nil)
    JR.put(this, :touchButtonsPaintable, nil)
    JR.put(this, :timeHelper, nil)
    JR.put(this, :released, false)
    JR.put(this, :METHOD_NAME, nil)
    JR.put(this, :RELEASE, nil)
    JR.put(this, :FAST_REPEAT, nil)
    JR.put(this, :IGNORE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
        
        JR.rput(this, :timeHelper, TimeDelayHelper.jnew(250))
        JR.put(this, :released, true)
        JR.rput(this, :METHOD_NAME, "onCompleteMotionGestureInputEvent")
        JR.rput(this, :RELEASE, "Ignoring: MotionGestureInput Release")
        JR.rput(this, :FAST_REPEAT, "Ignoring: MotionGestureInput Repeated To Quickly")
        JR.rput(this, :IGNORE, "Ignoring: Until Released")
    nil
  end


  def jnew(p_inputMappingInterface, p_basicColor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_inputMappingInterface, p_basicColor)
    this
  end

  def jinit(this, p_inputMappingInterface, p_basicColor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      ProcessPaintable.jinit(this)
      jinitfields(this)
        JR.rput(this, :inputMappingInterface, p_inputMappingInterface)
        JR.call(CompleteMotionGestureInputEventHandler.jm_getInstance(), :jm_addListenerInterface, [this])
        JR.rput(this, :touchButtonsPaintable, TouchButtonsMappingPaintable.jnew(p_basicColor))
    end)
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
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "onCompleteMotionGestureInputEvent"])
            l_touchMotionGestureFactory = TouchMotionGestureFactory.jm_getInstance()
            l_gameKeyCompleteMotionGestureInputEvent = p_completeMotionGestureInputEvent
            l_gameKey = JR.call(l_gameKeyCompleteMotionGestureInputEvent, :jm_getGameKey, [])
            l_motionGestureInput = JR.call(p_completeMotionGestureInputEvent, :jm_getMotionGestureInput, [])
            if (l_motionGestureInput == JR.get(l_touchMotionGestureFactory, :RELEASED)) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :RELEASE), this, JR.get(this, :METHOD_NAME)])
                JR.put(this, :released, true)
                throw({:jreturn, nil})
            end
            if ((l_motionGestureInput == JR.get(TouchMotionGestureFactory.jm_getInstance(), :NO_MOTION)) && !JR.call(JR.get(this, :timeHelper), :jm_isTimeTNT, [])) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :FAST_REPEAT), this, JR.get(this, :METHOD_NAME)])
                throw({:jreturn, nil})
            end
            if !JR.get(this, :released) do
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(this, :IGNORE), this, JR.get(this, :METHOD_NAME)])
                throw({:jreturn, nil})
            end
            JR.put(this, :released, false)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["GameKey: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [l_gameKey])]), :jm_append, [" MotionGestureInput: "]), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [l_motionGestureInput])]), :jm_toString, []), this, JR.get(this, :METHOD_NAME)])
            JR.call(JR.get(this, :inputMappingInterface), :jm_processInputMapping, [l_gameKey, l_motionGestureInput])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(this, :METHOD_NAME), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_process(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(CompleteMotionGestureInputEventHandler.jm_getInstance(), :jm_removeListener, [this])
    end)
  end
end


