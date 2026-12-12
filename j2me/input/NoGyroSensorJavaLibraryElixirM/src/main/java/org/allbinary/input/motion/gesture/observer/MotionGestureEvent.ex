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

defmodule MotionGestureEvent do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: AllBinaryEventObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setMotionGesture), do: MotionGestureInput
  def jparam_type(:jm_setPreviousPoint), do: GPoint
  def jparam_type(:jm_setCurrentPoint), do: GPoint
  def jparam_type(_), do: nil

def jstatic_PREVIOUS(), do: JR.static_get(__MODULE__, :PREVIOUS, fn -> " Previous: " end)
  def jstatic_set_PREVIOUS(value), do: JR.static_put(__MODULE__, :PREVIOUS, value)
def jstatic_HASHCODE(), do: JR.static_get(__MODULE__, :HASHCODE, fn -> " hashcode: " end)
  def jstatic_set_HASHCODE(value), do: JR.static_put(__MODULE__, :HASHCODE, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :motionGesture, nil)
    JR.put(this, :id, 0)
    JR.put(this, :previousPoint, nil)
    JR.put(this, :currentPoint, nil)
    JR.put(this, :commonLabels, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :motionGesture, JR.get(TouchMotionGestureFactory.jm_getInstance(), :NO_MOTION))
        
        JR.put(this, :previousPoint, JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO))
        JR.put(this, :currentPoint, JR.get(PointFactory.jm_getInstance(), :ZERO_ZERO))
        JR.put(this, :commonLabels, CommonLabels.jm_getInstance())
    nil
  end


  def jnew(p_source, p_id, p_motionGesture) when is_integer(p_id) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_source, p_id, p_motionGesture)
    this
  end

  def jinit(this, p_source, p_id, p_motionGesture) when is_integer(p_id) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        AllBinaryEventObject.jinit(this, p_source)
        MotionGestureEvent.jinitfields(this)
        JR.put(this, :id, p_id)
        JR.call(this, :jm_setMotionGesture, [p_motionGesture])
    end)
  end


  def jm_getMotionGesture(this) do
    _ = this
    JR.get(this, :motionGesture)
  end


  def jm_setMotionGesture(this, p_motionGesture) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :motionGesture, p_motionGesture)
    end)
  end


  def jm_getPreviousPoint(this) do
    _ = this
    JR.get(this, :previousPoint)
  end


  def jm_setPreviousPoint(this, p_previousPoint) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :previousPoint, p_previousPoint)
    end)
  end


  def jm_getCurrentPoint(this) do
    _ = this
    JR.get(this, :currentPoint)
  end


  def jm_setCurrentPoint(this, p_currentPoint) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :currentPoint, p_currentPoint)
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        l_stringUtil = StringUtil.jm_getInstance()
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.get(this, :motionGesture)])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonLabels), :CURRENT)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.get(this, :currentPoint)])])
        JR.call(l_stringBuffer, :jm_append, [MotionGestureEvent.jstatic_PREVIOUS()])
        JR.call(l_stringBuffer, :jm_append, [JR.call(l_stringUtil, :jm_toString, [JR.get(this, :previousPoint)])])
        JR.call(l_stringBuffer, :jm_append, [MotionGestureEvent.jstatic_HASHCODE()])
        JR.call(l_stringBuffer, :jm_appendint, [JR.int32(JR.call(TsUtil.jm_getInstance(), :jm_hashCode, [this]))])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getId(this) do
    _ = this
    JR.get(this, :id)
  end
end


