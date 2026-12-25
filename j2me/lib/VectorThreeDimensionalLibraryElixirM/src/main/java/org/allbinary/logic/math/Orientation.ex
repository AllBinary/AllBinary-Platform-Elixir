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
# package org.allbinary.logic.math

defmodule Orientation do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 3), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NONE(), do: JR.static_get(__MODULE__, :NONE, fn -> nil end)
  def jstatic_set_NONE(value), do: JR.static_put(__MODULE__, :NONE, value)
def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -> nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NONE, fn -> jstatic_set_NONE(Orientation.jnew(0, 0, 0)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -> jstatic_set_SINGLETON(Orientation.jnew(0, 0, 0)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :yaw, nil)
    JR.put(this, :pitch, nil)
    JR.put(this, :roll, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :yaw, BasicDecimal.jnew(0))
        JR.rput(this, :pitch, BasicDecimal.jnew(0))
        JR.rput(this, :roll, BasicDecimal.jnew(0))
    nil
  end


  def jm_getInstance(p_yaw, p_pitch, p_roll) when is_integer(p_yaw) and is_integer(p_pitch) and is_integer(p_roll) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        JR.call(JR.get(Orientation.jstatic_SINGLETON(), :yaw), :jm_setint, [p_yaw])
        JR.call(JR.get(Orientation.jstatic_SINGLETON(), :pitch), :jm_setint, [p_pitch])
        JR.call(JR.get(Orientation.jstatic_SINGLETON(), :roll), :jm_setint, [p_roll])
        throw({:jreturn, Orientation.jstatic_SINGLETON()})
    end)
  end


  def jnew(p_yaw, p_pitch, p_roll) when is_integer(p_yaw) and is_integer(p_pitch) and is_integer(p_roll) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_yaw, p_pitch, p_roll)
    this
  end

  def jinit(this, p_yaw, p_pitch, p_roll) when is_integer(p_yaw) and is_integer(p_pitch) and is_integer(p_roll) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(JR.get(this, :yaw), :jm_setint, [p_yaw])
        JR.call(JR.get(this, :pitch), :jm_setint, [p_pitch])
        JR.call(JR.get(this, :roll), :jm_setint, [p_roll])
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["Y: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :yaw), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [" P: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :pitch), :jm_toString, [])])
        JR.call(l_stringBuffer, :jm_append, [" R: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :roll), :jm_toString, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


