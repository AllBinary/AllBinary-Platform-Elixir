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
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(UnitTechnologySingletonFactory.jnew()) end)
    end)
    nil
  end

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
    JR.class_init(__MODULE__)
    UnitTechnologySingletonFactory.jstatic_instance()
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
      _ = nil
        JR.call(this, :jm_setDamage, [0])
        JR.call(this, :jm_setHealth, [0])
        JR.call(this, :jm_setReload, [0])
        JR.call(this, :jm_setRepair, [0])
        JR.call(this, :jm_setSpeed, [0])
    end)
  end


  def jm_getDamage(this) do
    _ = this
    JR.get(this, :damage)
  end


  def jm_setDamage(this, p_damage) when is_integer(p_damage) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :damage, p_damage)
    end)
  end


  def jm_getHealth(this) do
    _ = this
    JR.get(this, :health)
  end


  def jm_setHealth(this, p_health) when is_integer(p_health) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :health, p_health)
    end)
  end


  def jm_getReload(this) do
    _ = this
    JR.get(this, :reload)
  end


  def jm_setReload(this, p_reload) when is_integer(p_reload) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :reload, p_reload)
    end)
  end


  def jm_getRepair(this) do
    _ = this
    JR.get(this, :repair)
  end


  def jm_setRepair(this, p_repair) when is_integer(p_repair) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :repair, p_repair)
    end)
  end


  def jm_getSpeed(this) do
    _ = this
    JR.get(this, :speed)
  end


  def jm_setSpeed(this, p_speed) when is_integer(p_speed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :speed, p_speed)
    end)
  end
end


