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
# package org.allbinary.input.motion.gesture

defmodule MirrorMotionGestureEventUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> MirrorMotionGestureEventUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :motionEventCircularPool, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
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
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :motionEventCircularPool, MotionEventCircularPool.jm_createPool(J.Integer.jstatic_MAX_VALUE()))
    end)
  end


  def jm_mirrorVerticle(this, p_motionGestureEvent, p_halfWidth) when is_integer(p_halfWidth) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_event = JR.call(JR.get(this, :motionEventCircularPool), :jm_getInstance, [JR.call(p_motionGestureEvent, :jm_getMotionGesture, [])])
        l_previousNewX = JR.call(this, :jm_getNewX, [JR.call(JR.call(p_motionGestureEvent, :jm_getPreviousPoint, []), :jm_getX, []), p_halfWidth])
        l_currentNewX = JR.call(this, :jm_getNewX, [JR.call(JR.call(p_motionGestureEvent, :jm_getCurrentPoint, []), :jm_getX, []), p_halfWidth])
        l_pointFactory = PointFactory.jm_getInstance()
        l_mirroredPreviousPoint = JR.call(l_pointFactory, :jm_createXY, [l_previousNewX, JR.call(JR.call(p_motionGestureEvent, :jm_getPreviousPoint, []), :jm_getY, [])])
        l_mirroredCurrentPoint = JR.call(l_pointFactory, :jm_createXY, [l_currentNewX, JR.call(JR.call(p_motionGestureEvent, :jm_getCurrentPoint, []), :jm_getY, [])])
        JR.call(l_event, :jm_setPreviousPoint, [l_mirroredPreviousPoint])
        JR.call(l_event, :jm_setCurrentPoint, [l_mirroredCurrentPoint])
        throw({:jreturn, l_event})
    end)
  end


  def jm_getNewX(this, p_x, p_halfWidth) when is_integer(p_x) and is_integer(p_halfWidth) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :newX, 0)
        if (p_x > p_halfWidth) do
            JR.lset(f, :newX, JR.int32(p_halfWidth - (JR.int32(p_x - p_halfWidth))))
        else
            JR.lset(f, :newX, JR.int32(p_halfWidth + (JR.int32(p_halfWidth - p_x))))
        end
        throw({:jreturn, JR.lget(f, :newX)})
    end)
  end


  def jm_getInstance() do
    MirrorMotionGestureEventUtil.jstatic_instance()
  end
end


