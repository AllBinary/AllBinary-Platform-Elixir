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

defmodule MotionEventCircularPool do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_createPool, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstance), do: MotionGestureInput
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :lockObject, nil)
    JR.put(this, :MIN, 0)
    JR.put(this, :eventPool, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :lockObject, SynchObject.jnew())
        JR.put(this, :MIN, JR.call(JR.get(TouchMotionGestureFactory.jm_getInstance(), :LAST_MOTION), :jm_getId, []))
        JR.rput(this, :eventPool, AllBinaryEventCircularPool.jnew(JR.int32((JR.int32(JR.get(InputFactory.jm_getInstance(), :MAX) - 1)) - JR.get(this, :MIN))))
    nil
  end


  def jm_createPool(p_id) when is_integer(p_id) do
    MotionEventCircularPool.jnew(p_id)
  end


  def jnew(p_id) when is_integer(p_id) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_id)
    this
  end

  def jinit(this, p_id) when is_integer(p_id) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :eventPool), :jm_initAllBinaryEventCircularPool, [MotionEventFactory.jnew(JR.get(this, :eventPool), p_id)])
    end)
  end


  def jm_getInstance(this, p_motionGestureInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.synchronized(JR.get(this, :lockObject), fn ->
            throw({:jreturn, JR.call(JR.get(this, :eventPool), :jm_getInstance, [JR.int32(JR.call(p_motionGestureInput, :jm_getId, []) - JR.get(this, :MIN))])})
        end)
    end)
  end
end


