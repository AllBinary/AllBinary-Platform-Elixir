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
# package org.allbinary.input.motion.button

defmodule CurrentlyPressedTouchButtonSingleton do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_remove), do: TouchButtonInput
  def jparam_type(:jm_contains), do: TouchButtonInput
  def jparam_type(:jm_add), do: TouchButtonInput
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(CurrentlyPressedTouchButtonSingleton.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :list, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :list, BasicArrayListD.jnew())
    nil
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    CurrentlyPressedTouchButtonSingleton.jstatic_instance()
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
        nil
    end)
  end


  def jm_size(this) do
    _ = this
    JR.call(JR.get(this, :list), :jm_size, [])
  end


  def jm_removeAt(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(JR.get(this, :list), :jm_removeAt, [p_index])
  end


  def jm_remove(this, p_touchButtonInput) do
    _ = this
    JR.call(JR.get(this, :list), :jm_remove, [p_touchButtonInput])
  end


  def jm_get(this, p_index) when is_integer(p_index) do
    _ = this
    JR.aget(JR.get(JR.get(this, :list), :objectArray), p_index)
  end


  def jm_contains(this, p_touchButtonInput) do
    _ = this
    JR.call(JR.get(this, :list), :jm_contains, [p_touchButtonInput])
  end


  def jm_add(this, p_touchButtonInput) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :list), :jm_add, [p_touchButtonInput])
    end)
  end
end


