# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

defmodule RTSLayerUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_downgrade), do: RTSLayer
  def jparam_type(:jm_upgrade), do: RTSLayer
  def jparam_type(:jm_getWeaponPropertiesCost), do: WeaponProperties
  def jparam_type(:jm_getCost), do: RTSLayer
  def jparam_type(:jm_getDowngradeCost), do: RTSLayer
  def jparam_type(:jm_getUpgradeCost), do: RTSLayer
  def jparam_type(:jm_destroyAndClear), do: BasicArrayList
  def jparam_type(:jm_createFakeRTSLayerHashtable), do: BaseRaceTrackGeographicMap
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> RTSLayerUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :groupCommonFactory, nil)
    JR.put(this, :MAX_RELOAD_TIME, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :groupCommonFactory, GroupCommonFactory.jm_getInstance())
        JR.put(this, :MAX_RELOAD_TIME, div(J.Integer.jstatic_MAX_VALUE(), 100000))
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
        throw({:jreturn, RTSLayerUtil.jstatic_instance()})
    end)
  end


  def jm_createWeaponProperties(this, p_weaponProperties, p_currentLevel, p_lastLevel) when is_integer(p_currentLevel) and is_integer(p_lastLevel) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :weaponProperties, p_weaponProperties)
      JR.lset(f, :currentLevel, p_currentLevel)
      JR.lset(f, :lastLevel, p_lastLevel)
        JR.lset(f, :reloadTime, JR.call(JR.lget(f, :weaponProperties), :jm_getReloadTime, []))
        if (JR.lget(f, :lastLevel) > JR.lget(f, :currentLevel)) do
            JR.lset(f, :reloadTime, JR.int64(JR.lget(f, :reloadTime) + 50))
        else
            if (JR.lget(f, :lastLevel) < JR.lget(f, :currentLevel)) do
            JR.lset(f, :reloadTime, JR.int64(JR.lget(f, :reloadTime) - 50))
        end
        end
        JR.lset(f, :newWeaponProperties, WeaponProperties.jnew(JR.lget(f, :reloadTime), JR.call(JR.lget(f, :weaponProperties), :jm_getTargetingTime, []), JR.call(JR.call(JR.lget(f, :weaponProperties), :jm_getSpeed, []), :jm_getUnscaled, []), (JR.divide(JR.call(JR.lget(f, :weaponProperties), :jm_getDamage, []), JR.lget(f, :lastLevel)) * JR.lget(f, :currentLevel)), JR.call(JR.lget(f, :weaponProperties), :jm_getDissipation, [])))
        throw({:jreturn, JR.lget(f, :newWeaponProperties)})
    end)
  end


  def jm_downgrade(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        JR.call(JR.lget(f, :rtsLayer), :jm_setLevel, [(JR.call(JR.lget(f, :rtsLayer), :jm_getLevel, []) - 1)])
        JR.lset(f, :partInterfaceArray, JR.call(JR.lget(f, :rtsLayer), :jm_getPartInterfaceArray, []))
        JR.lset(f, :size, JR.alength(JR.lget(f, :partInterfaceArray)))
        JR.lset(f, :partInterface, nil)
        JR.lset(f, :index, JR.lget(f, :size))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :partInterface, JR.aget(JR.lget(f, :partInterfaceArray), JR.lget(f, :index)))
            JR.call(JR.lget(f, :partInterface), :jm_setWeaponProperties, [JR.call(this, :jm_createWeaponProperties, [JR.call(JR.lget(f, :partInterface), :jm_getWeaponProperties, []), JR.call(JR.lget(f, :rtsLayer), :jm_getLevel, []), JR.add(JR.call(JR.lget(f, :rtsLayer), :jm_getLevel, []), 1)])])
        end)
        JR.call(JR.lget(f, :rtsLayer), :jm_select, [])
    end)
  end


  def jm_upgrade(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        JR.call(JR.lget(f, :rtsLayer), :jm_setLevel, [JR.add(JR.call(JR.lget(f, :rtsLayer), :jm_getLevel, []), 1)])
        JR.lset(f, :partInterfaceArray, JR.call(JR.lget(f, :rtsLayer), :jm_getPartInterfaceArray, []))
        JR.lset(f, :size, JR.alength(JR.lget(f, :partInterfaceArray)))
        JR.lset(f, :partInterface, nil)
        JR.lset(f, :index, JR.lget(f, :size))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :partInterface, JR.aget(JR.lget(f, :partInterfaceArray), JR.lget(f, :index)))
            JR.call(JR.lget(f, :partInterface), :jm_setWeaponProperties, [JR.call(this, :jm_createWeaponProperties, [JR.call(JR.lget(f, :partInterface), :jm_getWeaponProperties, []), JR.call(JR.lget(f, :rtsLayer), :jm_getLevel, []), (JR.call(JR.lget(f, :rtsLayer), :jm_getLevel, []) - 1)])])
        end)
        JR.call(JR.lget(f, :rtsLayer), :jm_select, [])
    end)
  end


  def jm_getCostExponential(this, p_cost) when is_integer(p_cost) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :cost, p_cost)
        throw({:jreturn, (div((JR.int64(JR.int64(JR.lget(f, :cost) * JR.lget(f, :cost)) * JR.lget(f, :cost))), (JR.int64(JR.lget(f, :cost) * 1000))))})
    end)
  end


  def jm_getWeaponPropertiesCost(this, p_weaponProperties) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :weaponProperties, p_weaponProperties)
        JR.lset(f, :cost, (JR.add(JR.add(JR.call(JR.lget(f, :weaponProperties), :jm_getDamage, []), JR.call(JR.lget(f, :weaponProperties), :jm_getRange, [])), (Bitwise.bsr((JR.divide(JR.get(this, :MAX_RELOAD_TIME), JR.call(JR.lget(f, :weaponProperties), :jm_getReloadTime, []))), 1)))))
        JR.lset(f, :cost, JR.call(this, :jm_getCostExponential, [JR.lget(f, :cost)]))
        throw({:jreturn, JR.int32(JR.lget(f, :cost))})
    end)
  end


  def jm_getCost(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        JR.lset(f, :total, 0)
        JR.lset(f, :partInterfaceArray, JR.call(JR.lget(f, :rtsLayer), :jm_getPartInterfaceArray, []))
        JR.lset(f, :size, JR.alength(JR.lget(f, :partInterfaceArray)))
        JR.lset(f, :partInterface, nil)
        JR.lset(f, :weaponProperties, nil)
        JR.lset(f, :index, JR.int32(JR.lget(f, :size) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :partInterface, JR.aget(JR.lget(f, :partInterfaceArray), JR.lget(f, :index)))
            JR.lset(f, :weaponProperties, JR.call(JR.lget(f, :partInterface), :jm_getWeaponProperties, []))
            JR.lset(f, :total, JR.int32(JR.lget(f, :total) + JR.call(this, :jm_getWeaponPropertiesCost, [JR.lget(f, :weaponProperties)])))
        end)
        throw({:jreturn, JR.lget(f, :total)})
    end)
  end


  def jm_getDowngradeCost(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        JR.lset(f, :partInterfaceArray, JR.call(JR.lget(f, :rtsLayer), :jm_getPartInterfaceArray, []))
        JR.lset(f, :size, JR.alength(JR.lget(f, :partInterfaceArray)))
        JR.lset(f, :downgradeCost, 0)
        JR.lset(f, :partInterface, nil)
        JR.lset(f, :weaponProperties, nil)
        JR.lset(f, :downgradeWeaponCost, 0)
        JR.lset(f, :currentWeaponCost, 0)
        JR.lset(f, :index, JR.int32(JR.lget(f, :size) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :partInterface, JR.aget(JR.lget(f, :partInterfaceArray), JR.lget(f, :index)))
            JR.lset(f, :weaponProperties, JR.call(JR.lget(f, :partInterface), :jm_getWeaponProperties, []))
            JR.lset(f, :downgradeWeaponCost, JR.call(this, :jm_getWeaponPropertiesCost, [JR.call(this, :jm_createWeaponProperties, [JR.lget(f, :weaponProperties), (JR.call(JR.lget(f, :rtsLayer), :jm_getLevel, []) - 1), JR.call(JR.lget(f, :rtsLayer), :jm_getLevel, [])])]))
            JR.lset(f, :currentWeaponCost, JR.call(this, :jm_getWeaponPropertiesCost, [JR.lget(f, :weaponProperties)]))
            JR.lset(f, :downgradeCost, JR.int32(JR.lget(f, :downgradeCost) + (JR.int32(JR.lget(f, :currentWeaponCost) - JR.lget(f, :downgradeWeaponCost)))))
        end)
        JR.lset(f, :downgradeCost, div(JR.int32(JR.lget(f, :downgradeCost) * 9), 10))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Total Cost: "]), :jm_appendint, [JR.lget(f, :downgradeCost)]), :jm_toString, []), this, "getDowngradeCost"])
        throw({:jreturn, JR.lget(f, :downgradeCost)})
    end)
  end


  def jm_getUpgradeCost(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        JR.lset(f, :upgradeCost, 0)
        JR.lset(f, :partInterfaceArray, JR.call(JR.lget(f, :rtsLayer), :jm_getPartInterfaceArray, []))
        JR.lset(f, :size, JR.alength(JR.lget(f, :partInterfaceArray)))
        JR.lset(f, :partInterface, nil)
        JR.lset(f, :weaponProperties, nil)
        JR.lset(f, :upgradedWeaponCost, 0)
        JR.lset(f, :currentWeaponCost, 0)
        JR.lset(f, :index, JR.int32(JR.lget(f, :size) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :partInterface, JR.aget(JR.lget(f, :partInterfaceArray), JR.lget(f, :index)))
            JR.lset(f, :weaponProperties, JR.call(JR.lget(f, :partInterface), :jm_getWeaponProperties, []))
            JR.lset(f, :upgradedWeaponCost, JR.call(this, :jm_getWeaponPropertiesCost, [JR.call(this, :jm_createWeaponProperties, [JR.lget(f, :weaponProperties), JR.add(JR.call(JR.lget(f, :rtsLayer), :jm_getLevel, []), 1), JR.call(JR.lget(f, :rtsLayer), :jm_getLevel, [])])]))
            JR.lset(f, :currentWeaponCost, JR.call(this, :jm_getWeaponPropertiesCost, [JR.lget(f, :weaponProperties)]))
            JR.lset(f, :upgradeCost, JR.int32(JR.lget(f, :upgradeCost) + (JR.int32(JR.lget(f, :upgradedWeaponCost) - JR.lget(f, :currentWeaponCost)))))
        end)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Total Cost: "]), :jm_appendint, [JR.lget(f, :upgradeCost)]), :jm_toString, []), this, "getUpgradeCost"])
        throw({:jreturn, JR.lget(f, :upgradeCost)})
    end)
  end


  def jm_destroyAndClear(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :list, p_list)
        JR.lset(f, :rtsLayer, nil)
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :list), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :rtsLayer, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
            JR.call(JR.lget(f, :rtsLayer), :jm_setDestroyed, [true])
        end)
        JR.call(JR.lget(f, :list), :jm_clear, [])
    end)
  end


  def jm_createFakeRTSLayerHashtable(this, p_baseRaceTrackGeographicMap) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :baseRaceTrackGeographicMap, p_baseRaceTrackGeographicMap)
        JR.lset(f, :hashtable, JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, []))
        JR.lset(f, :layerManager, FakeLayerManager.jnew(GameInfo.jstatic_NONE()))
        JR.call(JR.lget(f, :layerManager), :jm_setGeographicMapInterface, [JR.afrom([JR.lget(f, :baseRaceTrackGeographicMap)])])
        JR.call(JR.lget(f, :hashtable), :jm_put, [AllBinaryGameLayerManager.jstatic_ID(), JR.lget(f, :layerManager)])
        JR.call(JR.lget(f, :hashtable), :jm_put, [JR.get(DirectionFactory.jm_getInstance(), :NAME), JR.get(DirectionFactory.jm_getInstance(), :LEFT)])
        JR.call(JR.lget(f, :hashtable), :jm_put, [JR.get(JR.get(this, :groupCommonFactory), :ID), JR.get(BasicGroupFactory.jm_getInstance(), :NONE_ARRAY)])
        throw({:jreturn, JR.lget(f, :hashtable)})
    end)
  end
end


