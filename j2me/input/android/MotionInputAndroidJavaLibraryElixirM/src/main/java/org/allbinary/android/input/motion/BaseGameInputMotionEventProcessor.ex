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

defmodule BaseGameInputMotionEventProcessor do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MotionEventProcessor
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_process), do: MotionEvent
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :commonStrings, nil)
    JR.put(this, :gameMotionGestureListener, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        
    nil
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
        JR.rput(this, :gameMotionGestureListener, GameMotionGestureListener.jnew(MotionGestureReceiveInterfaceFactory.jm_getInstance()))
        JR.call(this, :jm_addListener, [])
    end)
  end


  def jm_process(this, p_motionEvent) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_addListener(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_motionGesturesHandler = BasicMotionGesturesHandler.jm_getInstance()
        JR.call(l_motionGesturesHandler, :jm_addListenerInterface, [JR.get(this, :gameMotionGestureListener)])
    end)
  end
end


