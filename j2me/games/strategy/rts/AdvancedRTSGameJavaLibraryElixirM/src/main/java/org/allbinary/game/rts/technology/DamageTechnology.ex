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

defmodule DamageTechnology do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [RTSInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :level, 0)
    JR.put(this, :maxLevel, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_maxLevel) when is_integer(p_maxLevel) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_maxLevel)
    this
  end

  def jinit(this, p_maxLevel) when is_integer(p_maxLevel) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :maxLevel, p_maxLevel)
    end)
  end


  def jm_isCompleted(this) do
    _ = this
    false
  end


  def jm_getPercentComplete(this) do
    _ = this
    0
  end


  def jm_getLevel(this) do
    _ = this
    JR.get(this, :level)
  end


  def jm_getMaxLevel(this) do
    _ = this
    JR.get(this, :maxLevel)
  end


  def jm_getCost(this) do
    _ = this
    0
  end


  def jm_downgrade(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getDowngradeCost(this) do
    _ = this
    0
  end


  def jm_isDowngradeable(this) do
    _ = this
    false
  end


  def jm_getUpgradeCost(this) do
    _ = this
    JR.int32((JR.int32(JR.call(this, :jm_getLevel, []) * JR.call(this, :jm_getLevel, []))) * 1000)
  end


  def jm_isUpgradeable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(this, :jm_getLevel, []) < JR.call(this, :jm_getMaxLevel, [])) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_upgrade(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.postinc(this, :level, 1, :int32)
        l_unitTechnologySingletonFactory = UnitTechnologySingletonFactory.jm_getInstance()
        JR.call(l_unitTechnologySingletonFactory, :jm_setDamage, [JR.int32(JR.call(l_unitTechnologySingletonFactory, :jm_getDamage, []) + (JR.int32(JR.call(this, :jm_getLevel, []) * 100)))])
    end)
  end


  def jm_isSelfUpgradeable(this) do
    _ = this
    false
  end
end


