#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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
# package org.allbinary.android.input.motion.api1

defmodule GameInputMotionEventProcessorAPI1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseGameInputMotionEventProcessor
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: MotionEvent
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :motionRecognizer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :motionRecognizer, AllMotionRecognizer.jnew())
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (GameInputMotionEventProcessorAPI1.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GameInputMotionEventProcessorAPI1.jstatic_set_instance(GameInputMotionEventProcessorAPI1.jnew())
        end
        throw({:jreturn, GameInputMotionEventProcessorAPI1.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      BaseGameInputMotionEventProcessor.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_process(this, p_motionEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_x = JR.int32(JR.call(p_motionEvent, :jm_getX, []))
            l_y = JR.int32(JR.call(p_motionEvent, :jm_getY, []))
            l_action = JR.call(p_motionEvent, :jm_getAction, [])
            if (l_action == MotionEvent.jstatic_ACTION_DOWN()) do
                JR.call(JR.get(this, :motionRecognizer), :jm_processStartMotionEvent, [l_x, l_y, JR.call(p_motionEvent, :jm_getDeviceId, []), 0])
            else
                if ((l_action == MotionEvent.jstatic_ACTION_UP()) || (l_action == MotionEvent.jstatic_ACTION_CANCEL())) do
                JR.call(JR.get(this, :motionRecognizer), :jm_processEndMotionEvent, [l_x, l_y, JR.call(p_motionEvent, :jm_getDeviceId, []), 0])
            else
                if (l_action == MotionEvent.jstatic_ACTION_MOVE()) do
                JR.call(JR.get(this, :motionRecognizer), :jm_processDraggedMotionEvent, [l_x, l_y, JR.call(p_motionEvent, :jm_getDeviceId, []), 0])
            end
            end
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :PROCESS), JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


