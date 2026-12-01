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
# package org.allbinary.game.layer

defmodule AdvancedPlayerOwnedRTSLayers do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: PlayerOwnedRTSLayers
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_addUnit), do: RTSLayer
  def jparam_type(:jm_addWaypoint), do: RTSLayer
  def jparam_type(:jm_addBase), do: RTSLayer
  def jparam_type(:jm_addGarrison), do: RTSLayer
  def jparam_type(:jm_addHouse), do: RTSLayer
  def jparam_type(:jm_addLab), do: RTSLayer
  def jparam_type(:jm_addFactory), do: RTSLayer
  def jparam_type(:jm_removeUnit), do: AllBinaryGameLayer
  def jparam_type(:jm_removeWaypoint), do: AllBinaryGameLayer
  def jparam_type(:jm_removeBuilding), do: AllBinaryGameLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :unitsList, nil)
    JR.put(this, :waypointsList, nil)
    JR.put(this, :buildingList, nil)
    JR.put(this, :baseList, nil)
    JR.put(this, :garrisonList, nil)
    JR.put(this, :houseList, nil)
    JR.put(this, :labList, nil)
    JR.put(this, :factoryList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :unitsList, BasicArrayListD.jnew())
        JR.put(this, :waypointsList, BasicArrayListD.jnew())
        JR.put(this, :buildingList, BasicArrayListD.jnew())
        JR.put(this, :baseList, BasicArrayListD.jnew())
        JR.put(this, :garrisonList, BasicArrayListD.jnew())
        JR.put(this, :houseList, BasicArrayListD.jnew())
        JR.put(this, :labList, BasicArrayListD.jnew())
        JR.put(this, :factoryList, BasicArrayListD.jnew())
    nil
  end

  def jinit(this) do
    PlayerOwnedRTSLayers.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_addUnit(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        JR.call(JR.get(this, :unitsList), :jm_add, [JR.lget(f, :rtsLayer)])
        JR.call(JR.get(this, :rtsLayerList), :jm_add, [JR.lget(f, :rtsLayer)])
    end)
  end


  def jm_addWaypoint(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        JR.call(JR.get(this, :waypointsList), :jm_add, [JR.lget(f, :rtsLayer)])
        JR.call(JR.get(this, :rtsLayerList), :jm_add, [JR.lget(f, :rtsLayer)])
    end)
  end


  def jm_addBase(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        JR.call(JR.get(this, :baseList), :jm_add, [JR.lget(f, :rtsLayer)])
        JR.call(JR.get(this, :buildingList), :jm_add, [JR.lget(f, :rtsLayer)])
        JR.call(JR.get(this, :rtsLayerList), :jm_add, [JR.lget(f, :rtsLayer)])
    end)
  end


  def jm_addGarrison(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        JR.call(JR.get(this, :garrisonList), :jm_add, [JR.lget(f, :rtsLayer)])
        JR.call(JR.get(this, :buildingList), :jm_add, [JR.lget(f, :rtsLayer)])
        JR.call(JR.get(this, :rtsLayerList), :jm_add, [JR.lget(f, :rtsLayer)])
    end)
  end


  def jm_addHouse(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        JR.call(JR.get(this, :houseList), :jm_add, [JR.lget(f, :rtsLayer)])
        JR.call(JR.get(this, :buildingList), :jm_add, [JR.lget(f, :rtsLayer)])
        JR.call(JR.get(this, :rtsLayerList), :jm_add, [JR.lget(f, :rtsLayer)])
    end)
  end


  def jm_addLab(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        JR.call(JR.get(this, :labList), :jm_add, [JR.lget(f, :rtsLayer)])
        JR.call(JR.get(this, :buildingList), :jm_add, [JR.lget(f, :rtsLayer)])
        JR.call(JR.get(this, :rtsLayerList), :jm_add, [JR.lget(f, :rtsLayer)])
    end)
  end


  def jm_addFactory(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :rtsLayer, p_rtsLayer)
        JR.call(JR.get(this, :factoryList), :jm_add, [JR.lget(f, :rtsLayer)])
        JR.call(JR.get(this, :buildingList), :jm_add, [JR.lget(f, :rtsLayer)])
        JR.call(JR.get(this, :rtsLayerList), :jm_add, [JR.lget(f, :rtsLayer)])
    end)
  end


  def jm_removeUnit(this, p_gameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gameLayer, p_gameLayer)
        JR.call(JR.get(this, :unitsList), :jm_remove, [JR.lget(f, :gameLayer)])
        JR.call(JR.get(this, :rtsLayerList), :jm_remove, [JR.lget(f, :gameLayer)])
    end)
  end


  def jm_removeWaypoint(this, p_gameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :gameLayer, p_gameLayer)
        JR.call(JR.get(this, :waypointsList), :jm_remove, [JR.lget(f, :gameLayer)])
        JR.call(JR.get(this, :rtsLayerList), :jm_remove, [JR.lget(f, :gameLayer)])
    end)
  end


  def jm_getUnitsList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :unitsList)})
    end)
  end


  def jm_getWaypointsList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :waypointsList)})
    end)
  end


  def jm_getBaseList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :baseList)})
    end)
  end


  def jm_getGarrisonList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :garrisonList)})
    end)
  end


  def jm_getHouseList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :houseList)})
    end)
  end


  def jm_getLabList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :labList)})
    end)
  end


  def jm_getFactoryList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :factoryList)})
    end)
  end


  def jm_getTotalBuildings(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.int32(JR.int32(JR.int32(JR.int32(JR.call(JR.get(this, :baseList), :jm_size, []) + JR.call(JR.get(this, :garrisonList), :jm_size, [])) + JR.call(JR.get(this, :houseList), :jm_size, [])) + JR.call(JR.get(this, :labList), :jm_size, [])) + JR.call(JR.get(this, :factoryList), :jm_size, []))})
    end)
  end


  def jm_removeBuilding(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerInterface, p_layerInterface)
        JR.call(JR.get(this, :buildingList), :jm_add, [JR.lget(f, :layerInterface)])
        if JR.call(JR.call(this, :jm_getBaseList, []), :jm_remove, [JR.lget(f, :layerInterface)]) do
            JR.call(JR.get(this, :rtsLayerList), :jm_remove, [JR.lget(f, :layerInterface)])
        else
            if JR.call(JR.call(this, :jm_getFactoryList, []), :jm_remove, [JR.lget(f, :layerInterface)]) do
            JR.call(JR.get(this, :rtsLayerList), :jm_remove, [JR.lget(f, :layerInterface)])
        else
            if JR.call(JR.call(this, :jm_getGarrisonList, []), :jm_remove, [JR.lget(f, :layerInterface)]) do
            JR.call(JR.get(this, :rtsLayerList), :jm_remove, [JR.lget(f, :layerInterface)])
        else
            if JR.call(JR.call(this, :jm_getLabList, []), :jm_remove, [JR.lget(f, :layerInterface)]) do
            JR.call(JR.get(this, :rtsLayerList), :jm_remove, [JR.lget(f, :layerInterface)])
        else
            if JR.call(JR.call(this, :jm_getHouseList, []), :jm_remove, [JR.lget(f, :layerInterface)]) do
            JR.call(JR.get(this, :rtsLayerList), :jm_remove, [JR.lget(f, :layerInterface)])
        end
        end
        end
        end
        end
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.scall(PlayerOwnedRTSLayers, :jm_toString, [this])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Bases: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(JR.call(this, :jm_getBaseList, []), :jm_size, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Factory: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(JR.call(this, :jm_getFactoryList, []), :jm_size, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Garrison: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(JR.call(this, :jm_getGarrisonList, []), :jm_size, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Labs: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(JR.call(this, :jm_getLabList, []), :jm_size, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Houses: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(JR.call(this, :jm_getHouseList, []), :jm_size, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Waypoints: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(JR.call(this, :jm_getWaypointsList, []), :jm_size, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Units: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(JR.call(this, :jm_getUnitsList, []), :jm_size, [])])
        throw({:jreturn, JR.call(JR.lget(f, :stringBuffer), :jm_toString, [])})
    end)
  end


  def jm_getBuildingList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :buildingList)})
    end)
  end
end


