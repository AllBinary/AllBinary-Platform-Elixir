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

  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_NULL_LAP_INFO(), do: JR.static_get(__MODULE__, :NULL_LAP_INFO, fn -> LapInfo.jnew(-1) end)
  def jstatic_set_NULL_LAP_INFO(value), do: JR.static_put(__MODULE__, :NULL_LAP_INFO, value)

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
      JR.lset(f, :totalLaps, p_totalLaps)
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :totalLaps, JR.lget(f, :totalLaps))
        JR.put(this, :numberOfLaps, 1)
    end)
  end


  def jm_add(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.postinc(this, :numberOfLaps, 1)
    end)
  end


  def jm_getCurrentLap(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :numberOfLaps)})
    end)
  end


  def jm_getTotalLaps(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :totalLaps)})
    end)
  end


  def jm_isDone(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.get(this, :numberOfLaps) >= JR.get(this, :totalLaps)) do
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["isDone: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendboolean, [JR.call(this, :jm_isDone, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" CurrentLap: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(this, :jm_getCurrentLap, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Total Laps: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(this, :jm_getTotalLaps, [])])
        throw({:jreturn, JR.call(JR.lget(f, :stringBuffer), :jm_toString, [])})
    end)
  end
end


