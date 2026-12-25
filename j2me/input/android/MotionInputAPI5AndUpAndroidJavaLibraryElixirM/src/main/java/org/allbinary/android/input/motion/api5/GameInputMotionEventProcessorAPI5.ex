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
# package org.allbinary.android.input.motion.api5

defmodule GameInputMotionEventProcessorAPI5 do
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
    JR.put(this, :displayInfo, nil)
    JR.put(this, :motionRecognizerArray, nil)
    JR.put(this, :TOTAL_MINUS_ONE, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :displayInfo, DisplayInfoSingleton.jm_getInstance())
        
        
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (GameInputMotionEventProcessorAPI5.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GameInputMotionEventProcessorAPI5.jstatic_set_instance(GameInputMotionEventProcessorAPI5.jnew())
        end
        throw({:jreturn, GameInputMotionEventProcessorAPI5.jstatic_instance()})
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
        l_size = JR.get(GameInputMotionInfoAPI5.jm_getInstance(), :MAX_POINTERS)
        JR.rput(this, :motionRecognizerArray, JR.anew(l_size, nil))
        JR.put(this, :TOTAL_MINUS_ONE, l_size)
        (jloop_n69701 = fn jloop_n69701, l_index ->
          if (l_index < l_size) do
            JR.aset(JR.get(this, :motionRecognizerArray), l_index, AllMotionRecognizer.jnew())
            jloop_n69701.(jloop_n69701, JR.int32(l_index + 1))
          end
        end
        jloop_n69701.(jloop_n69701, 0))
    end)
  end


  def jm_isValid(this, p_pointerId) when is_integer(p_pointerId) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_pointerId > JR.get(this, :TOTAL_MINUS_ONE)) do
            l_message = "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: "
            ForcedLogUtil.jm_log(JR.str(l_message) <> JR.str(p_pointerId), this)
            throw({:jreturn, false})
        else
            throw({:jreturn, true})
        end
    end)
  end

  def jm_isValid(this, a1), do: JR.scall(BaseGameInputMotionEventProcessor, :jm_isValid, [this, a1])


  def jm_process(this, p_motionEvent) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_action = JR.call(p_motionEvent, :jm_getAction, [])
            JR.lset(f, :total, JR.alength(JR.get(this, :motionRecognizerArray)))
            if (JR.lget(f, :total) > JR.call(p_motionEvent, :jm_getPointerCount, [])) do
                JR.lset(f, :total, JR.call(p_motionEvent, :jm_getPointerCount, []))
            else
                l_message = "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): "
                ForcedLogUtil.jm_log(JR.str(l_message) <> JR.str(JR.call(p_motionEvent, :jm_getPointerCount, [])), this)
            end
            l_totalMinusOne = JR.int32(JR.lget(f, :total) - 1)
            if (l_action == MotionEvent.jstatic_ACTION_DOWN()) do
                (jloop_n71644 = fn jloop_n71644, l_pointerIndex ->
                  if (l_pointerIndex >= 0) do
                    JR.lset(f, :pointerId, JR.call(p_motionEvent, :jm_getPointerId, [l_pointerIndex]))
                    if __MODULE__.jm_isValid(this, JR.lget(f, :pointerId)) do
                        JR.lset(f, :scalableListener, JR.call(JR.get(this, :displayInfo), :jm_getScalableListener, []))
                        JR.lset(f, :x, JR.int32((JR.fdiv(((JR.call(p_motionEvent, :jm_getX, [l_pointerIndex]) - JR.call(JR.get(this, :displayInfo), :jm_getLeft, []))), JR.call(JR.lget(f, :scalableListener), :jm_getRatio, [JR.call(JR.get(this, :displayInfo), :jm_getRatio, [])])))))
                        JR.lset(f, :y, JR.int32((JR.fdiv(((JR.call(p_motionEvent, :jm_getY, [l_pointerIndex]) - JR.call(JR.get(this, :displayInfo), :jm_getTop, []))), JR.call(JR.lget(f, :scalableListener), :jm_getRatio, [JR.call(JR.get(this, :displayInfo), :jm_getRatio, [])])))))
                        JR.call(JR.aget(JR.get(this, :motionRecognizerArray), JR.lget(f, :pointerId)), :jm_processStartMotionEvent, [JR.lget(f, :x), JR.lget(f, :y), JR.call(p_motionEvent, :jm_getDeviceId, []), 0])
                    end
                    jloop_n71644.(jloop_n71644, JR.int32(l_pointerIndex - 1))
                  end
                end
                jloop_n71644.(jloop_n71644, l_totalMinusOne))
            else
                if ((l_action == MotionEvent.jstatic_ACTION_UP()) || (l_action == MotionEvent.jstatic_ACTION_CANCEL())) do
                (jloop_n71057 = fn jloop_n71057, l_pointerIndex ->
                  if (l_pointerIndex >= 0) do
                    JR.lset(f, :pointerId, JR.call(p_motionEvent, :jm_getPointerId, [l_pointerIndex]))
                    if __MODULE__.jm_isValid(this, JR.lget(f, :pointerId)) do
                        JR.lset(f, :scalableListener, JR.call(JR.get(this, :displayInfo), :jm_getScalableListener, []))
                        JR.lset(f, :x, JR.int32((JR.fdiv(((JR.call(p_motionEvent, :jm_getX, [l_pointerIndex]) - JR.call(JR.get(this, :displayInfo), :jm_getLeft, []))), JR.call(JR.lget(f, :scalableListener), :jm_getRatio, [JR.call(JR.get(this, :displayInfo), :jm_getRatio, [])])))))
                        JR.lset(f, :y, JR.int32((JR.fdiv(((JR.call(p_motionEvent, :jm_getY, [l_pointerIndex]) - JR.call(JR.get(this, :displayInfo), :jm_getTop, []))), JR.call(JR.lget(f, :scalableListener), :jm_getRatio, [JR.call(JR.get(this, :displayInfo), :jm_getRatio, [])])))))
                        JR.call(JR.aget(JR.get(this, :motionRecognizerArray), JR.lget(f, :pointerId)), :jm_processEndMotionEvent, [JR.lget(f, :x), JR.lget(f, :y), JR.call(p_motionEvent, :jm_getDeviceId, []), 0])
                    end
                    jloop_n71057.(jloop_n71057, JR.int32(l_pointerIndex - 1))
                  end
                end
                jloop_n71057.(jloop_n71057, l_totalMinusOne))
            else
                if (l_action == MotionEvent.jstatic_ACTION_MOVE()) do
                (jloop_n70478 = fn jloop_n70478, l_pointerIndex ->
                  if (l_pointerIndex >= 0) do
                    JR.lset(f, :pointerId, JR.call(p_motionEvent, :jm_getPointerId, [l_pointerIndex]))
                    if __MODULE__.jm_isValid(this, JR.lget(f, :pointerId)) do
                        JR.lset(f, :scalableListener, JR.call(JR.get(this, :displayInfo), :jm_getScalableListener, []))
                        JR.lset(f, :x, JR.int32((JR.fdiv(((JR.call(p_motionEvent, :jm_getX, [l_pointerIndex]) - JR.call(JR.get(this, :displayInfo), :jm_getLeft, []))), JR.call(JR.lget(f, :scalableListener), :jm_getRatio, [JR.call(JR.get(this, :displayInfo), :jm_getRatio, [])])))))
                        JR.lset(f, :y, JR.int32((JR.fdiv(((JR.call(p_motionEvent, :jm_getY, [l_pointerIndex]) - JR.call(JR.get(this, :displayInfo), :jm_getTop, []))), JR.call(JR.lget(f, :scalableListener), :jm_getRatio, [JR.call(JR.get(this, :displayInfo), :jm_getRatio, [])])))))
                        JR.call(JR.aget(JR.get(this, :motionRecognizerArray), JR.lget(f, :pointerId)), :jm_processDraggedMotionEvent, [JR.lget(f, :x), JR.lget(f, :y), JR.call(p_motionEvent, :jm_getDeviceId, []), 0])
                    end
                    jloop_n70478.(jloop_n70478, JR.int32(l_pointerIndex - 1))
                  end
                end
                jloop_n70478.(jloop_n70478, l_totalMinusOne))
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


