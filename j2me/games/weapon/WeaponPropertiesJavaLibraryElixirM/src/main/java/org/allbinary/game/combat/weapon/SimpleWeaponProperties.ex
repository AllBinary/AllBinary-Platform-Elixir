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
# package org.allbinary.game.combat.weapon

defmodule SimpleWeaponProperties do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_set), do: SimpleWeaponProperties
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :damage, 0)
    JR.put(this, :dissipation, 0)
    JR.put(this, :range, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_set(this, p_simpleWeaponProperties) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setDamage, [JR.call(p_simpleWeaponProperties, :jm_getDamage, [])])
        JR.call(this, :jm_setDissipation, [JR.call(p_simpleWeaponProperties, :jm_getDissipation, [])])
        JR.call(this, :jm_setRange, [JR.call(p_simpleWeaponProperties, :jm_getRange, [])])
    end)
  end


  def jm_setDamage(this, p_damage) when is_integer(p_damage) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :damage, p_damage)
    end)
  end


  def jm_getDamage(this) do
    _ = this
    JR.get(this, :damage)
  end


  def jm_setDissipation(this, p_dissipation) when is_integer(p_dissipation) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :dissipation, p_dissipation)
    end)
  end


  def jm_getDissipation(this) do
    _ = this
    JR.get(this, :dissipation)
  end


  def jm_getRange(this) do
    _ = this
    JR.get(this, :range)
  end


  def jm_setRange(this, p_range) when is_integer(p_range) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :range, p_range)
    end)
  end
end


