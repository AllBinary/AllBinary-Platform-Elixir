# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layer.waypoint

defmodule WaypointBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [EventListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGameLayerManager), do: AllBinaryGameLayerManager
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_getPathFindingInfo), do: GeographicMapCellPosition
  def jparam_type(:jm_getPathsListRunnable), do: GeographicMapCellPosition
  def jparam_type(:jm_getPathsListFromCacheOnly), do: GeographicMapCellPosition
  def jparam_type(:jm_visit), do: PathFindingLayerInterface
  def jparam_type(_), do: nil

def jstatic_NULL_WAYPOINT_BASE(), do: JR.static_get(__MODULE__, :NULL_WAYPOINT_BASE, fn -> WaypointBase.jnew(NoSound.jm_getInstance()) end)
  def jstatic_set_NULL_WAYPOINT_BASE(value), do: JR.static_put(__MODULE__, :NULL_WAYPOINT_BASE, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :connectedWaypointList, nil)
    JR.put(this, :sound, nil)
    JR.put(this, :allBinaryGameLayerManagerP, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :connectedWaypointList, BasicArrayListD.jnew())
        
        JR.put(this, :allBinaryGameLayerManagerP, AllBinaryGameLayerManager.jm_getNullInstance())
    nil
  end


  def jnew(p_sound) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_sound)
    this
  end

  def jinit(this, p_sound) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :sound, p_sound)
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :sound, JR.lget(f, :sound))
    end)
  end


  def jm_getSound(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :sound)})
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryGameLayerManager, p_allBinaryGameLayerManager)
        JR.put(this, :allBinaryGameLayerManagerP, JR.lget(f, :allBinaryGameLayerManager))
    end)
  end


  def jm_getConnectedWaypointList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :connectedWaypointList)})
    end)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :eventObject, p_eventObject)
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_getPathFindingInfo(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getPathsList(this, p_geographicMapCellPosition, p_pathFindingInfo, p_multipassState) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
      JR.lset(f, :pathFindingInfo, p_pathFindingInfo)
      JR.lset(f, :multipassState, p_multipassState)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getPathsListRunnable(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getPathsListFromCacheOnly(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_visit(this, p_unitLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :unitLayer, p_unitLayer)
        nil
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_getType(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, 0})
    end)
  end
end


