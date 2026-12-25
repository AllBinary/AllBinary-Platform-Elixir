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

  def jrc(), do: 1
  def jsuper(), do: BuildingPropertiesFactory
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getEfficiencyPerLevel), do: BuildingLayer
  def jparam_type(:jm_getDamageFloaters), do: BuildingLayer
  def jparam_type(:jm_getHealthBar), do: BuildingLayer
  def jparam_type(:jm_getTrackingEvent), do: BuildingLayer
  def jparam_type(_), do: nil

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> nil end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instanceC, fn -> jstatic_set_instanceC(SimulatedBuildingPropertiesFactory.jnew()) end)
    end)
    nil
  end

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
    JR.class_init(__MODULE__)
    SimulatedBuildingPropertiesFactory.jstatic_instanceC()
  end


  def jm_getEfficiencyPerLevel(this, p_buildingLayer) do
    _ = this
    0
  end


  def jm_getDamageFloaters(this, p_buildingLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_damageFloaters = DamageFloaters.jm_getInstance()
        JR.rput(this, :damageFloatersPaintableInterface, l_damageFloaters)
        throw({:jreturn, l_damageFloaters})
    end)
  end


  def jm_getHealthBar(this, p_buildingLayer) do
    _ = this
    NullPaintable.jm_getInstance()
  end


  def jm_getHashtable(this) do
    _ = this
    JR.get(StdUtil.jm_getInstance(), :NULL_TABLE)
  end


  def jm_getTrackingEvent(this, p_buildingLayer) do
    _ = this
    TrackingEvent.jnew(TrackingEventHandler.jm_getInstance())
  end
end


