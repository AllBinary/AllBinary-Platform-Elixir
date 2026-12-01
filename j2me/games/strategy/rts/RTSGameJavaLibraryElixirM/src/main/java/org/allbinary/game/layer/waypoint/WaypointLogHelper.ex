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

defmodule WaypointLogHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_moveAwayFromBuilding), do: PathFindingLayerInterface
  def jparam_type(:jm_setRandomGeographicMapCellHistory), do: PathFindingLayerInterface
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> WaypointLogHelper.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
        throw({:jreturn, WaypointLogHelper.jstatic_instance()})
    end)
  end


  def jm_onWaypointEvent(this, p_associatedAdvancedRTSGameLayer, p_advancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :advancedRTSGameLayer, p_advancedRTSGameLayer)
        nil
    end)
  end


  def jm_addWaypointFromBuilding(this, p_associatedAdvancedRTSGameLayer, p_advancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :advancedRTSGameLayer, p_advancedRTSGameLayer)
        nil
    end)
  end


  def jm_addWaypointFromBuildingList(this, p_associatedAdvancedRTSGameLayer, p_advancedRTSGameLayer, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :advancedRTSGameLayer, p_advancedRTSGameLayer)
      JR.lset(f, :list, p_list)
        nil
    end)
  end


  def jm_insertWaypoint(this, p_associatedAdvancedRTSGameLayer, p_index, p_rtsLayer, p_waypointName) when is_integer(p_index) and (is_binary(p_waypointName) or is_nil(p_waypointName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :index, p_index)
      JR.lset(f, :rtsLayer, p_rtsLayer)
      JR.lset(f, :waypointName, p_waypointName)
        nil
    end)
  end


  def jm_insertWaypointList(this, p_associatedAdvancedRTSGameLayer, p_index, p_rtsLayer, p_waypointName, p_list) when is_integer(p_index) and (is_binary(p_waypointName) or is_nil(p_waypointName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :index, p_index)
      JR.lset(f, :rtsLayer, p_rtsLayer)
      JR.lset(f, :waypointName, p_waypointName)
      JR.lset(f, :list, p_list)
        nil
    end)
  end


  def jm_setRandomGeographicMapCellHistoryList(this, p_associatedAdvancedRTSGameLayer, p_pathsList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :pathsList, p_pathsList)
        nil
    end)
  end


  def jm_moveAwayFromBuilding(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        nil
    end)
  end


  def jm_needToMove(this, p_associatedAdvancedRTSGameLayer, p_unitWaypointBehavior) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :unitWaypointBehavior, p_unitWaypointBehavior)
        nil
    end)
  end


  def jm_setRandomGeographicMapCellHistory(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        nil
    end)
  end


  def jm_setCurrentPathGeographicMapCellPosition(this, p_associatedAdvancedRTSGameLayer, p_existingCurrentPathGeographicMapCellPosition, p_currentPathGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :existingCurrentPathGeographicMapCellPosition, p_existingCurrentPathGeographicMapCellPosition)
      JR.lset(f, :currentPathGeographicMapCellPosition, p_currentPathGeographicMapCellPosition)
        nil
    end)
  end


  def jm_setNextUnvisitedPathGeographicMapCellPosition(this, p_associatedAdvancedRTSGameLayer, p_existingNextUnvisitedPathGeographicMapCellPosition, p_nextUnvisitedPathGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :existingNextUnvisitedPathGeographicMapCellPosition, p_existingNextUnvisitedPathGeographicMapCellPosition)
      JR.lset(f, :nextUnvisitedPathGeographicMapCellPosition, p_nextUnvisitedPathGeographicMapCellPosition)
        nil
    end)
  end
end


