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
# package org.allbinary.game.layer.hud

defmodule LapInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_LAP_INFO(), do: JR.static_get(__MODULE__, :NULL_LAP_INFO, fn -> nil end)
  def jstatic_set_NULL_LAP_INFO(value), do: JR.static_put(__MODULE__, :NULL_LAP_INFO, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_LAP_INFO, fn -> jstatic_set_NULL_LAP_INFO(LapInfo.jnew(-1)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :numberOfLaps, 0)
    JR.put(this, :totalLaps, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_totalLaps) when is_integer(p_totalLaps) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_totalLaps)
    this
  end

  def jinit(this, p_totalLaps) when is_integer(p_totalLaps) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :totalLaps, p_totalLaps)
        JR.put(this, :numberOfLaps, 1)
    end)
  end


  def jm_add(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.postinc(this, :numberOfLaps, 1, :int32)
    end)
  end


  def jm_getCurrentLap(this) do
    _ = this
    JR.get(this, :numberOfLaps)
  end


  def jm_getTotalLaps(this) do
    _ = this
    JR.get(this, :totalLaps)
  end


  def jm_isDone(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :numberOfLaps) >= JR.get(this, :totalLaps)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, ["isDone: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(this, :jm_isDone, [])])
        JR.call(l_stringBuffer, :jm_append, [" CurrentLap: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getCurrentLap, [])])
        JR.call(l_stringBuffer, :jm_append, [" Total Laps: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(this, :jm_getTotalLaps, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


