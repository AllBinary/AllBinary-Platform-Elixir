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

  def jrc(), do: 1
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
        JR.rput(this, :unitsList, BasicArrayListD.jnew())
        JR.rput(this, :waypointsList, BasicArrayListD.jnew())
        JR.rput(this, :buildingList, BasicArrayListD.jnew())
        JR.rput(this, :baseList, BasicArrayListD.jnew())
        JR.rput(this, :garrisonList, BasicArrayListD.jnew())
        JR.rput(this, :houseList, BasicArrayListD.jnew())
        JR.rput(this, :labList, BasicArrayListD.jnew())
        JR.rput(this, :factoryList, BasicArrayListD.jnew())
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
      _ = nil
        JR.call(JR.get(this, :unitsList), :jm_add, [p_rtsLayer])
        JR.call(JR.get(this, :rtsLayerList), :jm_add, [p_rtsLayer])
    end)
  end


  def jm_addWaypoint(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :waypointsList), :jm_add, [p_rtsLayer])
        JR.call(JR.get(this, :rtsLayerList), :jm_add, [p_rtsLayer])
    end)
  end


  def jm_addBase(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :baseList), :jm_add, [p_rtsLayer])
        JR.call(JR.get(this, :buildingList), :jm_add, [p_rtsLayer])
        JR.call(JR.get(this, :rtsLayerList), :jm_add, [p_rtsLayer])
    end)
  end


  def jm_addGarrison(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :garrisonList), :jm_add, [p_rtsLayer])
        JR.call(JR.get(this, :buildingList), :jm_add, [p_rtsLayer])
        JR.call(JR.get(this, :rtsLayerList), :jm_add, [p_rtsLayer])
    end)
  end


  def jm_addHouse(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :houseList), :jm_add, [p_rtsLayer])
        JR.call(JR.get(this, :buildingList), :jm_add, [p_rtsLayer])
        JR.call(JR.get(this, :rtsLayerList), :jm_add, [p_rtsLayer])
    end)
  end


  def jm_addLab(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :labList), :jm_add, [p_rtsLayer])
        JR.call(JR.get(this, :buildingList), :jm_add, [p_rtsLayer])
        JR.call(JR.get(this, :rtsLayerList), :jm_add, [p_rtsLayer])
    end)
  end


  def jm_addFactory(this, p_rtsLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :factoryList), :jm_add, [p_rtsLayer])
        JR.call(JR.get(this, :buildingList), :jm_add, [p_rtsLayer])
        JR.call(JR.get(this, :rtsLayerList), :jm_add, [p_rtsLayer])
    end)
  end


  def jm_removeUnit(this, p_gameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :unitsList), :jm_remove, [p_gameLayer])
        JR.call(JR.get(this, :rtsLayerList), :jm_remove, [p_gameLayer])
    end)
  end


  def jm_removeWaypoint(this, p_gameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :waypointsList), :jm_remove, [p_gameLayer])
        JR.call(JR.get(this, :rtsLayerList), :jm_remove, [p_gameLayer])
    end)
  end


  def jm_getUnitsList(this) do
    _ = this
    JR.get(this, :unitsList)
  end


  def jm_getWaypointsList(this) do
    _ = this
    JR.get(this, :waypointsList)
  end


  def jm_getBaseList(this) do
    _ = this
    JR.get(this, :baseList)
  end


  def jm_getGarrisonList(this) do
    _ = this
    JR.get(this, :garrisonList)
  end


  def jm_getHouseList(this) do
    _ = this
    JR.get(this, :houseList)
  end


  def jm_getLabList(this) do
    _ = this
    JR.get(this, :labList)
  end


  def jm_getFactoryList(this) do
    _ = this
    JR.get(this, :factoryList)
  end


  def jm_getTotalBuildings(this) do
    _ = this
    JR.int32(JR.int32(JR.int32(JR.int32(JR.call(JR.get(this, :baseList), :jm_size, []) + JR.call(JR.get(this, :garrisonList), :jm_size, [])) + JR.call(JR.get(this, :houseList), :jm_size, [])) + JR.call(JR.get(this, :labList), :jm_size, [])) + JR.call(JR.get(this, :factoryList), :jm_size, []))
  end


  def jm_removeBuilding(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :buildingList), :jm_add, [p_layerInterface])
        if JR.call(JR.call(this, :jm_getBaseList, []), :jm_remove, [p_layerInterface]) do
            JR.call(JR.get(this, :rtsLayerList), :jm_remove, [p_layerInterface])
        else
            if JR.call(JR.call(this, :jm_getFactoryList, []), :jm_remove, [p_layerInterface]) do
            JR.call(JR.get(this, :rtsLayerList), :jm_remove, [p_layerInterface])
        else
            if JR.call(JR.call(this, :jm_getGarrisonList, []), :jm_remove, [p_layerInterface]) do
            JR.call(JR.get(this, :rtsLayerList), :jm_remove, [p_layerInterface])
        else
            if JR.call(JR.call(this, :jm_getLabList, []), :jm_remove, [p_layerInterface]) do
            JR.call(JR.get(this, :rtsLayerList), :jm_remove, [p_layerInterface])
        else
            if JR.call(JR.call(this, :jm_getHouseList, []), :jm_remove, [p_layerInterface]) do
            JR.call(JR.get(this, :rtsLayerList), :jm_remove, [p_layerInterface])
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
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.scall(PlayerOwnedRTSLayers, :jm_toString, [this])])
        JR.call(l_stringBuffer, :jm_append, [" Bases: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(this, :jm_getBaseList, []), :jm_size, [])])
        JR.call(l_stringBuffer, :jm_append, [" Factory: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(this, :jm_getFactoryList, []), :jm_size, [])])
        JR.call(l_stringBuffer, :jm_append, [" Garrison: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(this, :jm_getGarrisonList, []), :jm_size, [])])
        JR.call(l_stringBuffer, :jm_append, [" Labs: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(this, :jm_getLabList, []), :jm_size, [])])
        JR.call(l_stringBuffer, :jm_append, [" Houses: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(this, :jm_getHouseList, []), :jm_size, [])])
        JR.call(l_stringBuffer, :jm_append, [" Waypoints: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(this, :jm_getWaypointsList, []), :jm_size, [])])
        JR.call(l_stringBuffer, :jm_append, [" Units: "])
        JR.call(l_stringBuffer, :jm_appendint, [JR.call(JR.call(this, :jm_getUnitsList, []), :jm_size, [])])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end


  def jm_getBuildingList(this) do
    _ = this
    JR.get(this, :buildingList)
  end
end


