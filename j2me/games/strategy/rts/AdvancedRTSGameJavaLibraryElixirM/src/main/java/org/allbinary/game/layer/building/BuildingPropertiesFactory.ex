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

defmodule BuildingPropertiesFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getEfficiencyPerLevel), do: BuildingLayer
  def jparam_type(:jm_getDamageFloaters), do: BuildingLayer
  def jparam_type(:jm_getHealthBar), do: BuildingLayer
  def jparam_type(:jm_getTrackingEvent), do: BuildingLayer
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> BuildingPropertiesFactory.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :damageFloatersPaintableInterface, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :damageFloatersPaintableInterface, NullPaintable.jm_getInstance())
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


  def jm_getInstance() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, BuildingPropertiesFactory.jstatic_instance()})
    end)
  end


  def jm_getEfficiencyPerLevel(this, p_buildingLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :buildingLayer, p_buildingLayer)
        throw({:jreturn, JR.add(JR.divide(10000, JR.call(JR.lget(f, :buildingLayer), :jm_getMaxLevel, [])), JR.jrem(10000, JR.call(JR.lget(f, :buildingLayer), :jm_getMaxLevel, [])))})
    end)
  end


  def jm_getDamageFloaters(this, p_buildingLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :buildingLayer, p_buildingLayer)
        JR.lset(f, :damageFloaters, DamageFloaters.jm_getInstance())
        if JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(GameFeatureFactory.jm_getInstance(), :DAMAGE_FLOATERS)]) do
            JR.lset(f, :damageFloaters, PtsDamageFloaters.jnew(JR.lget(f, :buildingLayer)))
            JR.put(this, :damageFloatersPaintableInterface, JR.lget(f, :damageFloaters))
        else
            JR.lset(f, :damageFloaters, DamageFloaters.jnew())
        end
        throw({:jreturn, JR.lget(f, :damageFloaters)})
    end)
  end


  def jm_getHealthBar(this, p_buildingLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :buildingLayer, p_buildingLayer)
        JR.lset(f, :healthBar, NullPaintable.jm_getInstance())
        if JR.call(Features.jm_getInstance(), :jm_isFeature, [JR.get(GameFeatureFactory.jm_getInstance(), :HEALTH_BARS)]) do
            JR.lset(f, :healthBar, HealthBar.jnew(JR.lget(f, :buildingLayer), JR.call(JR.lget(f, :buildingLayer), :jm_getHealthInterface, []), HealthBarTwodAnimation.jnew(JR.lget(f, :buildingLayer), JR.get(BasicHudFactory.jm_getInstance(), :BOTTOMLEFT)), -1))
        end
        throw({:jreturn, JR.lget(f, :healthBar)})
    end)
  end


  def jm_getHashtable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, [])})
    end)
  end


  def jm_getTrackingEvent(this, p_buildingLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :buildingLayer, p_buildingLayer)
        throw({:jreturn, TrackingEvent.jnew(JR.lget(f, :buildingLayer))})
    end)
  end
end


