# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layer.building

defmodule SimulatedBuildingPropertiesFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: BuildingPropertiesFactory
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getEfficiencyPerLevel), do: BuildingLayer
  def jparam_type(:jm_getDamageFloaters), do: BuildingLayer
  def jparam_type(:jm_getHealthBar), do: BuildingLayer
  def jparam_type(:jm_getTrackingEvent), do: BuildingLayer
  def jparam_type(_), do: nil

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> SimulatedBuildingPropertiesFactory.jnew() end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
    nil
  end

  def jinit(this) do
    BuildingPropertiesFactory.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, SimulatedBuildingPropertiesFactory.jstatic_instanceC()})
    end)
  end


  def jm_getEfficiencyPerLevel(this, p_buildingLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :buildingLayer, p_buildingLayer)
        throw({:jreturn, 0})
    end)
  end


  def jm_getDamageFloaters(this, p_buildingLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :buildingLayer, p_buildingLayer)
        JR.lset(f, :damageFloaters, DamageFloaters.jm_getInstance())
        JR.put(this, :damageFloatersPaintableInterface, JR.lget(f, :damageFloaters))
        throw({:jreturn, JR.lget(f, :damageFloaters)})
    end)
  end


  def jm_getHealthBar(this, p_buildingLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :buildingLayer, p_buildingLayer)
        throw({:jreturn, NullPaintable.jm_getInstance()})
    end)
  end


  def jm_getHashtable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(StdUtil.jm_getInstance(), :NULL_TABLE)})
    end)
  end


  def jm_getTrackingEvent(this, p_buildingLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :buildingLayer, p_buildingLayer)
        throw({:jreturn, TrackingEvent.jnew(TrackingEventHandler.jm_getInstance())})
    end)
  end
end


