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

  def jrc(), do: 1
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

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(RTSLayerUtil.jnew()) end)
    end)
    nil
  end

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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :groupCommonFactory, GroupCommonFactory.jm_getInstance())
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
    JR.class_init(__MODULE__)
    RTSLayerUtil.jstatic_instance()
  end


  def jm_createWeaponProperties(this, p_weaponProperties, p_currentLevel, p_lastLevel) when is_integer(p_currentLevel) and is_integer(p_lastLevel) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :reloadTime, JR.call(p_weaponProperties, :jm_getReloadTime, []))
        if (p_lastLevel > p_currentLevel) do
            JR.lset(f, :reloadTime, JR.int64(JR.lget(f, :reloadTime) + 50))
        else
            if (p_lastLevel < p_currentLevel) do
            JR.lset(f, :reloadTime, JR.int64(JR.lget(f, :reloadTime) - 50))
        end
        end
        l_newWeaponProperties = WeaponProperties.jnew(JR.lget(f, :reloadTime), JR.call(p_weaponProperties, :jm_getTargetingTime, []), JR.call(JR.call(p_weaponProperties, :jm_getSpeed, []), :jm_getUnscaled, []), JR.int32(JR.idiv(JR.call(p_weaponProperties, :jm_getDamage, []), p_lastLevel) * p_currentLevel), JR.call(p_weaponProperties, :jm_getDissipation, []))
        throw({:jreturn, l_newWeaponProperties})
    end)
  end


  def jm_downgrade(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(p_rtsLayer, :jm_setLevel, [JR.int32(JR.call(p_rtsLayer, :jm_getLevel, []) - 1)])
        l_partInterfaceArray = JR.call(p_rtsLayer, :jm_getPartInterfaceArray, [])
        l_size = JR.alength(l_partInterfaceArray)
        JR.lset(f, :partInterface, nil)
        JR.lset(f, :index, l_size)
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :partInterface, JR.aget(l_partInterfaceArray, JR.lget(f, :index)))
            JR.call(JR.lget(f, :partInterface), :jm_setWeaponProperties, [__MODULE__.jm_createWeaponProperties(this, JR.call(JR.lget(f, :partInterface), :jm_getWeaponProperties, []), JR.call(p_rtsLayer, :jm_getLevel, []), JR.int32(JR.call(p_rtsLayer, :jm_getLevel, []) + 1))])
        end)
        JR.call(p_rtsLayer, :jm_select, [])
    end)
  end


  def jm_upgrade(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(p_rtsLayer, :jm_setLevel, [JR.int32(JR.call(p_rtsLayer, :jm_getLevel, []) + 1)])
        l_partInterfaceArray = JR.call(p_rtsLayer, :jm_getPartInterfaceArray, [])
        l_size = JR.alength(l_partInterfaceArray)
        JR.lset(f, :partInterface, nil)
        JR.lset(f, :index, l_size)
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.lset(f, :partInterface, JR.aget(l_partInterfaceArray, JR.lget(f, :index)))
            JR.call(JR.lget(f, :partInterface), :jm_setWeaponProperties, [__MODULE__.jm_createWeaponProperties(this, JR.call(JR.lget(f, :partInterface), :jm_getWeaponProperties, []), JR.call(p_rtsLayer, :jm_getLevel, []), JR.int32(JR.call(p_rtsLayer, :jm_getLevel, []) - 1))])
        end)
        JR.call(p_rtsLayer, :jm_select, [])
    end)
  end


  def jm_getCostExponential(this, p_cost) when is_integer(p_cost) do
    _ = this
    (JR.ldiv((JR.int64(JR.int64(p_cost * p_cost) * p_cost)), (JR.int64(p_cost * 1000))))
  end


  def jm_getWeaponPropertiesCost(this, p_weaponProperties) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :cost, (JR.int64(JR.int32(JR.call(p_weaponProperties, :jm_getDamage, []) + JR.call(p_weaponProperties, :jm_getRange, [])) + (Bitwise.bsr((JR.ldiv(JR.get(this, :MAX_RELOAD_TIME), JR.call(p_weaponProperties, :jm_getReloadTime, []))), 1)))))
        JR.lset(f, :cost, JR.call(this, :jm_getCostExponential, [JR.lget(f, :cost)]))
        throw({:jreturn, JR.int32(JR.lget(f, :cost))})
    end)
  end


  def jm_getCost(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :total, 0)
        l_partInterfaceArray = JR.call(p_rtsLayer, :jm_getPartInterfaceArray, [])
        l_size = JR.alength(l_partInterfaceArray)
        JR.lset(f, :partInterface, nil)
        JR.lset(f, :weaponProperties, nil)
        (jloop_n82407 = fn jloop_n82407, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :partInterface, JR.aget(l_partInterfaceArray, l_index))
            JR.lset(f, :weaponProperties, JR.call(JR.lget(f, :partInterface), :jm_getWeaponProperties, []))
            JR.lset(f, :total, JR.int32(JR.lget(f, :total) + __MODULE__.jm_getWeaponPropertiesCost(this, JR.lget(f, :weaponProperties))))
            jloop_n82407.(jloop_n82407, JR.int32(l_index - 1))
          end
        end
        jloop_n82407.(jloop_n82407, JR.int32(l_size - 1)))
        throw({:jreturn, JR.lget(f, :total)})
    end)
  end


  def jm_getDowngradeCost(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_partInterfaceArray = JR.call(p_rtsLayer, :jm_getPartInterfaceArray, [])
        l_size = JR.alength(l_partInterfaceArray)
        JR.lset(f, :downgradeCost, 0)
        JR.lset(f, :partInterface, nil)
        JR.lset(f, :weaponProperties, nil)
        JR.lset(f, :downgradeWeaponCost, 0)
        JR.lset(f, :currentWeaponCost, 0)
        (jloop_n82897 = fn jloop_n82897, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :partInterface, JR.aget(l_partInterfaceArray, l_index))
            JR.lset(f, :weaponProperties, JR.call(JR.lget(f, :partInterface), :jm_getWeaponProperties, []))
            JR.lset(f, :downgradeWeaponCost, __MODULE__.jm_getWeaponPropertiesCost(this, __MODULE__.jm_createWeaponProperties(this, JR.lget(f, :weaponProperties), JR.int32(JR.call(p_rtsLayer, :jm_getLevel, []) - 1), JR.call(p_rtsLayer, :jm_getLevel, []))))
            JR.lset(f, :currentWeaponCost, __MODULE__.jm_getWeaponPropertiesCost(this, JR.lget(f, :weaponProperties)))
            JR.lset(f, :downgradeCost, JR.int32(JR.lget(f, :downgradeCost) + (JR.int32(JR.lget(f, :currentWeaponCost) - JR.lget(f, :downgradeWeaponCost)))))
            jloop_n82897.(jloop_n82897, JR.int32(l_index - 1))
          end
        end
        jloop_n82897.(jloop_n82897, JR.int32(l_size - 1)))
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
        JR.lset(f, :upgradeCost, 0)
        l_partInterfaceArray = JR.call(p_rtsLayer, :jm_getPartInterfaceArray, [])
        l_size = JR.alength(l_partInterfaceArray)
        JR.lset(f, :partInterface, nil)
        JR.lset(f, :weaponProperties, nil)
        JR.lset(f, :upgradedWeaponCost, 0)
        JR.lset(f, :currentWeaponCost, 0)
        (jloop_n83660 = fn jloop_n83660, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :partInterface, JR.aget(l_partInterfaceArray, l_index))
            JR.lset(f, :weaponProperties, JR.call(JR.lget(f, :partInterface), :jm_getWeaponProperties, []))
            JR.lset(f, :upgradedWeaponCost, __MODULE__.jm_getWeaponPropertiesCost(this, __MODULE__.jm_createWeaponProperties(this, JR.lget(f, :weaponProperties), JR.int32(JR.call(p_rtsLayer, :jm_getLevel, []) + 1), JR.call(p_rtsLayer, :jm_getLevel, []))))
            JR.lset(f, :currentWeaponCost, __MODULE__.jm_getWeaponPropertiesCost(this, JR.lget(f, :weaponProperties)))
            JR.lset(f, :upgradeCost, JR.int32(JR.lget(f, :upgradeCost) + (JR.int32(JR.lget(f, :upgradedWeaponCost) - JR.lget(f, :currentWeaponCost)))))
            jloop_n83660.(jloop_n83660, JR.int32(l_index - 1))
          end
        end
        jloop_n83660.(jloop_n83660, JR.int32(l_size - 1)))
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, ["Total Cost: "]), :jm_appendint, [JR.lget(f, :upgradeCost)]), :jm_toString, []), this, "getUpgradeCost"])
        throw({:jreturn, JR.lget(f, :upgradeCost)})
    end)
  end


  def jm_destroyAndClear(this, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :rtsLayer, nil)
        (jloop_n84179 = fn jloop_n84179, l_index ->
          if (l_index >= 0) do
            JR.lset(f, :rtsLayer, JR.call(p_list, :jm_get, [l_index]))
            JR.call(JR.lget(f, :rtsLayer), :jm_setDestroyed, [true])
            jloop_n84179.(jloop_n84179, JR.int32(l_index - 1))
          end
        end
        jloop_n84179.(jloop_n84179, JR.int32(JR.call(p_list, :jm_size, []) - 1)))
        JR.call(p_list, :jm_clear, [])
    end)
  end


  def jm_createFakeRTSLayerHashtable(this, p_baseRaceTrackGeographicMap) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_hashtable = JR.call(StdUtil.jm_getInstance(), :jm_createHashtable, [])
        l_layerManager = FakeLayerManager.jnew(GameInfo.jstatic_NONE())
        JR.call(l_layerManager, :jm_setGeographicMapInterface, [JR.afrom([p_baseRaceTrackGeographicMap])])
        JR.call(l_hashtable, :jm_put, [AllBinaryGameLayerManager.jstatic_ID(), l_layerManager])
        JR.call(l_hashtable, :jm_put, [JR.get(DirectionFactory.jm_getInstance(), :NAME), JR.get(DirectionFactory.jm_getInstance(), :LEFT)])
        JR.call(l_hashtable, :jm_put, [JR.get(JR.get(this, :groupCommonFactory), :ID), JR.get(BasicGroupFactory.jm_getInstance(), :NONE_ARRAY)])
        throw({:jreturn, l_hashtable})
    end)
  end
end


