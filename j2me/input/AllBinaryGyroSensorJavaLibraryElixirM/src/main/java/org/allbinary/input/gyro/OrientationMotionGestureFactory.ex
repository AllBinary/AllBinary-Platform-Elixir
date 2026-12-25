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
# package org.allbinary.input.gyro

defmodule OrientationMotionGestureFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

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
    JR.put(this, :LEFT, nil)
    JR.put(this, :RIGHT, nil)
    JR.put(this, :UP, nil)
    JR.put(this, :DOWN, nil)
    JR.put(this, :ROLL_LEFT, nil)
    JR.put(this, :ROLL_RIGHT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
    nil
  end


  def jm_getInstance() do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (OrientationMotionGestureFactory.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            OrientationMotionGestureFactory.jstatic_set_instance(OrientationMotionGestureFactory.jnew())
        end
        throw({:jreturn, OrientationMotionGestureFactory.jstatic_instance()})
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
      JObject.jinit(this)
      jinitfields(this)
        l_MAX = JR.get(InputFactory.jm_getInstance(), :MAX)
        JR.rput(this, :LEFT, MotionGestureInput.jnew(JR.int32(l_MAX - 20), "Left Orient"))
        JR.rput(this, :RIGHT, MotionGestureInput.jnew(JR.int32(l_MAX - 21), "Right Orient"))
        JR.rput(this, :UP, MotionGestureInput.jnew(JR.int32(l_MAX - 22), "Up Orient"))
        JR.rput(this, :DOWN, MotionGestureInput.jnew(JR.int32(l_MAX - 23), "Down Orient"))
        JR.rput(this, :ROLL_LEFT, MotionGestureInput.jnew(JR.int32(l_MAX - 24), "Roll Left"))
        JR.rput(this, :ROLL_RIGHT, MotionGestureInput.jnew(JR.int32(l_MAX - 25), "Roll Right"))
    end)
  end
end


