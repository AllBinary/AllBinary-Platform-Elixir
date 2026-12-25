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

defmodule TouchMotionGestureFactory do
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
    JR.put(this, :PRESSED, nil)
    JR.put(this, :RELEASED, nil)
    JR.put(this, :DIAGONAL_DOWN_RIGHT, nil)
    JR.put(this, :DIAGONAL_DOWN_LEFT, nil)
    JR.put(this, :DIAGONAL_UP_RIGHT, nil)
    JR.put(this, :DIAGONAL_UP_LEFT, nil)
    JR.put(this, :SCROLL_UP, nil)
    JR.put(this, :SCROLL_DOWN, nil)
    JR.put(this, :NO_MOTION, nil)
    JR.put(this, :LAST_MOTION, nil)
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
        if (TouchMotionGestureFactory.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            TouchMotionGestureFactory.jstatic_set_instance(TouchMotionGestureFactory.jnew())
        end
        throw({:jreturn, TouchMotionGestureFactory.jstatic_instance()})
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
        JR.rput(this, :LEFT, MotionGestureInput.jnew(JR.int32(l_MAX - 3), "Left Touch"))
        JR.rput(this, :RIGHT, MotionGestureInput.jnew(JR.int32(l_MAX - 4), "Right Touch"))
        JR.rput(this, :UP, MotionGestureInput.jnew(JR.int32(l_MAX - 5), "Up Touch"))
        JR.rput(this, :DOWN, MotionGestureInput.jnew(JR.int32(l_MAX - 6), "Down Touch"))
        JR.rput(this, :PRESSED, MotionGestureInput.jnew(JR.int32(l_MAX - 7), "Screen Press"))
        JR.rput(this, :RELEASED, MotionGestureInput.jnew(JR.int32(l_MAX - 8), "Released"))
        JR.rput(this, :DIAGONAL_DOWN_RIGHT, MotionGestureInput.jnew(JR.int32(l_MAX - 9), "Diagonal Dn R"))
        JR.rput(this, :DIAGONAL_DOWN_LEFT, MotionGestureInput.jnew(JR.int32(l_MAX - 10), "Diagonal Dn L"))
        JR.rput(this, :DIAGONAL_UP_RIGHT, MotionGestureInput.jnew(JR.int32(l_MAX - 11), "Diagonal Up R"))
        JR.rput(this, :DIAGONAL_UP_LEFT, MotionGestureInput.jnew(JR.int32(l_MAX - 12), "Diagonal Up L"))
        JR.rput(this, :SCROLL_UP, MotionGestureInput.jnew(JR.int32(l_MAX - 13), "Scroll Up"))
        JR.rput(this, :SCROLL_DOWN, MotionGestureInput.jnew(JR.int32(l_MAX - 14), "Scroll Down"))
        JR.rput(this, :NO_MOTION, MotionGestureInput.jnew(JR.int32(l_MAX - 2), "No Motion"))
        JR.rput(this, :LAST_MOTION, MotionGestureInput.jnew(JR.int32(l_MAX - 19), "Last Motion"))
    end)
  end
end


