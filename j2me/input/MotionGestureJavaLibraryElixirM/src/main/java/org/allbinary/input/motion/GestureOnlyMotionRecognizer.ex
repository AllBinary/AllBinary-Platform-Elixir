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
# package org.allbinary.input.motion

defmodule GestureOnlyMotionRecognizer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MotionRecognizer
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_index(), do: JR.static_get(__MODULE__, :index, fn -> 0 end)
  def jstatic_set_index(value), do: JR.static_put(__MODULE__, :index, value)
def jstatic_pointCircularPool(), do: JR.static_get(__MODULE__, :pointCircularPool, fn -> nil end)
  def jstatic_set_pointCircularPool(value), do: JR.static_put(__MODULE__, :pointCircularPool, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :pointCircularPool, fn -> jstatic_set_pointCircularPool(GPointCircularPool.jnew(40)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :motionGestureRecognizer, nil)
    JR.put(this, :id, 0)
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
      MotionRecognizer.jinit(this)
      jinitfields(this)
        JR.put(this, :id, JR.postinc(GestureOnlyMotionRecognizer, :index, 1, :int32))
        JR.rput(this, :motionGestureRecognizer, MotionGestureRecognizer.jnew(JR.get(this, :id)))
    end)
  end


  def jm_processStartMotionEvent(this, p_x, p_y, p_deviceId, p_modifiers) when is_integer(p_x) and is_integer(p_y) and is_integer(p_deviceId) and is_integer(p_modifiers) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_point = JR.call(GestureOnlyMotionRecognizer.jstatic_pointCircularPool(), :jm_getNextInstance, [])
        JR.call(l_point, :jm_setX, [p_x])
        JR.call(l_point, :jm_setY, [p_y])
        JR.call(JR.get(this, :motionGestureRecognizer), :jm_processPressedMotionEvent, [l_point, p_deviceId, p_modifiers])
    end)
  end

  def jm_processStartMotionEvent(this, a1, a2, a3, a4), do: JR.scall(MotionRecognizer, :jm_processStartMotionEvent, [this, a1, a2, a3, a4])


  def jm_processEndMotionEvent(this, p_x, p_y, p_deviceId, p_modifiers) when is_integer(p_x) and is_integer(p_y) and is_integer(p_deviceId) and is_integer(p_modifiers) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_point = JR.call(GestureOnlyMotionRecognizer.jstatic_pointCircularPool(), :jm_getNextInstance, [])
        JR.call(l_point, :jm_setX, [p_x])
        JR.call(l_point, :jm_setY, [p_y])
        JR.call(JR.get(this, :motionGestureRecognizer), :jm_processReleasedMotionEvent, [l_point, p_deviceId, p_modifiers])
    end)
  end

  def jm_processEndMotionEvent(this, a1, a2, a3, a4), do: JR.scall(MotionRecognizer, :jm_processEndMotionEvent, [this, a1, a2, a3, a4])


  def jm_processDraggedMotionEvent(this, p_x, p_y, p_deviceId, p_modifiers) when is_integer(p_x) and is_integer(p_y) and is_integer(p_deviceId) and is_integer(p_modifiers) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_point = JR.call(GestureOnlyMotionRecognizer.jstatic_pointCircularPool(), :jm_getNextInstance, [])
        JR.call(l_point, :jm_setX, [p_x])
        JR.call(l_point, :jm_setY, [p_y])
        JR.call(JR.get(this, :motionGestureRecognizer), :jm_processDraggedMotionEvent, [l_point, p_deviceId, p_modifiers])
    end)
  end

  def jm_processDraggedMotionEvent(this, a1, a2, a3, a4), do: JR.scall(MotionRecognizer, :jm_processDraggedMotionEvent, [this, a1, a2, a3, a4])
end


