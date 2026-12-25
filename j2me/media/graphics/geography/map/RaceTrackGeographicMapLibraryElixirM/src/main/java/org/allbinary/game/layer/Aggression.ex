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
# package org.allbinary.game.layer

defmodule Aggression do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setRam), do: J.Integer
  def jparam_type(:jm_setProjectile), do: J.Integer
  def jparam_type(:jm_setDrops), do: J.Integer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :ram, nil)
    JR.put(this, :projectile, nil)
    JR.put(this, :drops, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :ram, JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [0]))
        JR.rput(this, :projectile, JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [0]))
        JR.rput(this, :drops, JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [0]))
    nil
  end


  def jnew(p_ram, p_projectile, p_drops) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_ram, p_projectile, p_drops)
    this
  end

  def jinit(this, p_ram, p_projectile, p_drops) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setRam, [p_ram])
        JR.call(this, :jm_setProjectile, [p_projectile])
        JR.call(this, :jm_setDrops, [p_drops])
    end)
  end


  def jm_getRam(this) do
    _ = this
    JR.get(this, :ram)
  end


  def jm_setRam(this, p_ram) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :ram, p_ram)
    end)
  end


  def jm_getProjectile(this) do
    _ = this
    JR.get(this, :projectile)
  end


  def jm_setProjectile(this, p_projectile) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :projectile, p_projectile)
    end)
  end


  def jm_getDrops(this) do
    _ = this
    JR.get(this, :drops)
  end


  def jm_setDrops(this, p_drops) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :drops, p_drops)
    end)
  end
end


