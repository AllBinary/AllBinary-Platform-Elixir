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
# package org.allbinary.android.input.motion

defmodule TrackballGameInputMotionEventProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MotionEventProcessor
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: MotionEvent
  def jparam_type(_), do: nil

def jstatic_PROCESSOR(), do: JR.static_get(__MODULE__, :PROCESSOR, fn -> nil end)
  def jstatic_set_PROCESSOR(value), do: JR.static_put(__MODULE__, :PROCESSOR, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :PROCESSOR, fn -> jstatic_set_PROCESSOR(TrackballGameInputMotionEventProcessor.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :listener, nil)
    JR.put(this, :commonStrings, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :listener, SingleKeyPressGameKeyFromMotionGestureEventListener.jnew())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    TrackballGameInputMotionEventProcessor.jstatic_PROCESSOR()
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
      MotionEventProcessor.jinit(this)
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
            l_x = JR.call(p_motionEvent, :jm_getX, [])
            l_y = JR.call(p_motionEvent, :jm_getY, [])
            if (l_x < 0.0) do
                JR.call(JR.get(this, :listener), :jm_onCompleteMotionGestureInputEvent, [LeftTrackballInputToGameKeyEventAction.jm_getInstance()])
            else
                if (l_x > 0.0) do
                JR.call(JR.get(this, :listener), :jm_onCompleteMotionGestureInputEvent, [RightTrackballInputToGameKeyEventAction.jm_getInstance()])
            end
            end
            if (l_y < 0.0) do
                JR.call(JR.get(this, :listener), :jm_onCompleteMotionGestureInputEvent, [UpTrackballInputToGameKeyEventAction.jm_getInstance()])
            else
                if (l_y > 0.0) do
                JR.call(JR.get(this, :listener), :jm_onCompleteMotionGestureInputEvent, [DownTrackballInputToGameKeyEventAction.jm_getInstance()])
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


