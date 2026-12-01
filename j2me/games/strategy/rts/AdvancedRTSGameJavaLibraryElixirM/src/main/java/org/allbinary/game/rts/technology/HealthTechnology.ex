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

defmodule HealthTechnology do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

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
      JR.lset(f, :maxLevel, p_maxLevel)
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :maxLevel, JR.lget(f, :maxLevel))
    end)
  end


  def jm_isCompleted(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, false})
    end)
  end


  def jm_getPercentComplete(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, 0})
    end)
  end


  def jm_getLevel(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :level)})
    end)
  end


  def jm_getMaxLevel(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :maxLevel)})
    end)
  end


  def jm_getCost(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, 0})
    end)
  end


  def jm_downgrade(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_getDowngradeCost(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, 0})
    end)
  end


  def jm_isDowngradeable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, false})
    end)
  end


  def jm_getUpgradeCost(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.int32((JR.int32(JR.call(this, :jm_getLevel, []) * JR.call(this, :jm_getLevel, []))) * 1000)})
    end)
  end


  def jm_isUpgradeable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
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
      f = JR.frame()
      _ = f
        JR.postinc(this, :level, 1)
        JR.lset(f, :unitTechnologySingletonFactory, UnitTechnologySingletonFactory.jm_getInstance())
        JR.call(JR.lget(f, :unitTechnologySingletonFactory), :jm_setHealth, [JR.add(JR.call(JR.lget(f, :unitTechnologySingletonFactory), :jm_getHealth, []), (JR.int32(JR.call(this, :jm_getLevel, []) * 100)))])
    end)
  end


  def jm_isSelfUpgradeable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, false})
    end)
  end
end


