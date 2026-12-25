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
# package org.allbinary.direction

defmodule Direction do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_directionArray(), do: JR.static_get(__MODULE__, :directionArray, fn -> nil end)
  def jstatic_set_directionArray(value), do: JR.static_put(__MODULE__, :directionArray, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :directionArray, fn -> jstatic_set_directionArray(JR.anew(13, nil)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :name, nil)
    JR.put(this, :otherName, nil)
    JR.put(this, :value, 0)
    JR.put(this, :frameFactor, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
    nil
  end


  def jnew(p_name, p_otherName, p_value, p_frameFactor) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_otherName) or is_nil(p_otherName)) and is_integer(p_value) and is_integer(p_frameFactor) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_name, p_otherName, p_value, p_frameFactor)
    this
  end

  def jinit(this, p_name, p_otherName, p_value, p_frameFactor) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_otherName) or is_nil(p_otherName)) and is_integer(p_value) and is_integer(p_frameFactor) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.rput(this, :otherName, p_otherName)
        JR.put(this, :value, p_value)
        JR.put(this, :frameFactor, p_frameFactor)
        JR.aset(Direction.jstatic_directionArray(), p_value, this)
    end)
  end


  def jm_getInstance(p_direction) when is_integer(p_direction) do
    JR.class_init(__MODULE__)
    JR.aget(Direction.jstatic_directionArray(), p_direction)
  end


  def jm_getValue(this) do
    _ = this
    JR.get(this, :value)
  end


  def jm_getFrameFactor(this) do
    _ = this
    JR.get(this, :frameFactor)
  end


  def jm_getOtherName(this) do
    _ = this
    JR.get(this, :otherName)
  end


  def jm_getName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Direction: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" Or: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(this, :jm_getOtherName, [])])
        JR.call(l_stringBuffer, :jm_append, [" Value: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.get(this, :value)])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


