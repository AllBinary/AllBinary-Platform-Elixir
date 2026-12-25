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

  def jrc(), do: 1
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

def jstatic_NULL_WAYPOINT_BASE(), do: JR.static_get(__MODULE__, :NULL_WAYPOINT_BASE, fn -> nil end)
  def jstatic_set_NULL_WAYPOINT_BASE(value), do: JR.static_put(__MODULE__, :NULL_WAYPOINT_BASE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_WAYPOINT_BASE, fn -> jstatic_set_NULL_WAYPOINT_BASE(WaypointBase.jnew(NoSound.jm_getInstance())) end)
    end)
    nil
  end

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
        JR.rput(this, :connectedWaypointList, BasicArrayListD.jnew())
        
        JR.rput(this, :allBinaryGameLayerManagerP, AllBinaryGameLayerManager.jm_getNullInstance())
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
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :sound, p_sound)
    end)
  end


  def jm_getSound(this) do
    _ = this
    JR.get(this, :sound)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :allBinaryGameLayerManagerP, p_allBinaryGameLayerManager)
    end)
  end


  def jm_getConnectedWaypointList(this) do
    _ = this
    JR.get(this, :connectedWaypointList)
  end


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_getPathFindingInfo(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getPathsList(this, p_geographicMapCellPosition, p_pathFindingInfo, p_multipassState) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getPathsListRunnable(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getPathsListFromCacheOnly(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_visit(this, p_unitLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getType(this) do
    _ = this
    0
  end
end


