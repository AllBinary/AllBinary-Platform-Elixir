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
        JR.put(this, :ram, JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [0]))
        JR.put(this, :projectile, JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [0]))
        JR.put(this, :drops, JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [0]))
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
      JR.lset(f, :ram, p_ram)
      JR.lset(f, :projectile, p_projectile)
      JR.lset(f, :drops, p_drops)
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setRam, [JR.lget(f, :ram)])
        JR.call(this, :jm_setProjectile, [JR.lget(f, :projectile)])
        JR.call(this, :jm_setDrops, [JR.lget(f, :drops)])
    end)
  end


  def jm_getRam(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :ram)})
    end)
  end


  def jm_setRam(this, p_ram) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :ram, p_ram)
        JR.put(this, :ram, JR.lget(f, :ram))
    end)
  end


  def jm_getProjectile(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :projectile)})
    end)
  end


  def jm_setProjectile(this, p_projectile) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :projectile, p_projectile)
        JR.put(this, :projectile, JR.lget(f, :projectile))
    end)
  end


  def jm_getDrops(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :drops)})
    end)
  end


  def jm_setDrops(this, p_drops) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :drops, p_drops)
        JR.put(this, :drops, JR.lget(f, :drops))
    end)
  end
end


