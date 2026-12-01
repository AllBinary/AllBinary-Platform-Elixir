# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.rts.technology

defmodule UnitTechnologySingletonFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> UnitTechnologySingletonFactory.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :damage, 0)
    JR.put(this, :health, 0)
    JR.put(this, :reload, 0)
    JR.put(this, :repair, 0)
    JR.put(this, :speed, 0)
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
      f = JR.frame()
      _ = f
        throw({:jreturn, UnitTechnologySingletonFactory.jstatic_instance()})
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
        nil
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(this, :jm_setDamage, [0])
        JR.call(this, :jm_setHealth, [0])
        JR.call(this, :jm_setReload, [0])
        JR.call(this, :jm_setRepair, [0])
        JR.call(this, :jm_setSpeed, [0])
    end)
  end


  def jm_getDamage(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :damage)})
    end)
  end


  def jm_setDamage(this, p_damage) when is_integer(p_damage) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :damage, p_damage)
        JR.put(this, :damage, JR.lget(f, :damage))
    end)
  end


  def jm_getHealth(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :health)})
    end)
  end


  def jm_setHealth(this, p_health) when is_integer(p_health) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :health, p_health)
        JR.put(this, :health, JR.lget(f, :health))
    end)
  end


  def jm_getReload(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :reload)})
    end)
  end


  def jm_setReload(this, p_reload) when is_integer(p_reload) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :reload, p_reload)
        JR.put(this, :reload, JR.lget(f, :reload))
    end)
  end


  def jm_getRepair(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :repair)})
    end)
  end


  def jm_setRepair(this, p_repair) when is_integer(p_repair) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :repair, p_repair)
        JR.put(this, :repair, JR.lget(f, :repair))
    end)
  end


  def jm_getSpeed(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :speed)})
    end)
  end


  def jm_setSpeed(this, p_speed) when is_integer(p_speed) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :speed, p_speed)
        JR.put(this, :speed, JR.lget(f, :speed))
    end)
  end
end


