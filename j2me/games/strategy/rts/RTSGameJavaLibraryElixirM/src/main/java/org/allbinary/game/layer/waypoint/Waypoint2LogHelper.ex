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

defmodule Waypoint2LogHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTargetPath), do: PathFindingLayerInterface
  def jparam_type(:jm_wander), do: PathFindingLayerInterface
  def jparam_type(:jm_targetDestroyed), do: PathFindingLayerInterface
  def jparam_type(:jm_removeWaypointClear), do: PathFindingLayerInterface
  def jparam_type(:jm_clearTarget), do: PathFindingLayerInterface
  def jparam_type(:jm_targetMovedSoRetarget), do: PathFindingLayerInterface
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> Waypoint2LogHelper.jnew() end)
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
        throw({:jreturn, Waypoint2LogHelper.jstatic_instance()})
    end)
  end


  def jm_initRange(this, p_associatedAdvancedRTSGameLayer, p_closeRange, p_sensorRange) when is_integer(p_closeRange) and is_integer(p_sensorRange) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :closeRange, p_closeRange)
      JR.lset(f, :sensorRange, p_sensorRange)
        nil
    end)
  end


  def jm_processPossibleTarget(this, p_associatedAdvancedRTSGameLayer, p_unitWaypointBehavior2, p_layerInterface, p_anotherTargetDistance, p_isShorterThanCurrentTargetDistance, p_isCurrentTargetDestroyed) when is_integer(p_anotherTargetDistance) and is_boolean(p_isShorterThanCurrentTargetDistance) and is_boolean(p_isCurrentTargetDestroyed) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :unitWaypointBehavior2, p_unitWaypointBehavior2)
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :anotherTargetDistance, p_anotherTargetDistance)
      JR.lset(f, :isShorterThanCurrentTargetDistance, p_isShorterThanCurrentTargetDistance)
      JR.lset(f, :isCurrentTargetDestroyed, p_isCurrentTargetDestroyed)
        nil
    end)
  end


  def jm_processSetTarget(this, p_associatedAdvancedRTSGameLayer, p_unitWaypointBehavior2, p_layerInterface, p_anotherTargetDistance) when is_integer(p_anotherTargetDistance) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :unitWaypointBehavior2, p_unitWaypointBehavior2)
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :anotherTargetDistance, p_anotherTargetDistance)
        nil
    end)
  end


  def jm_processPossibleTargetCloser(this, p_associatedAdvancedRTSGameLayer, p_unitWaypointBehavior2, p_layerInterface, p_anotherTargetDistance) when is_integer(p_anotherTargetDistance) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :unitWaypointBehavior2, p_unitWaypointBehavior2)
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :anotherTargetDistance, p_anotherTargetDistance)
        nil
    end)
  end


  def jm_setTarget(this, p_associatedAdvancedRTSGameLayer, p_unitWaypointBehavior2, p_layerInterface, p_anotherTargetDistance) when is_integer(p_anotherTargetDistance) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :unitWaypointBehavior2, p_unitWaypointBehavior2)
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :anotherTargetDistance, p_anotherTargetDistance)
        nil
    end)
  end


  def jm_setTargetPath(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        nil
    end)
  end


  def jm_setTargetPathIgnoreNewPath(this, p_associatedAdvancedRTSGameLayer, p_unitWaypointBehavior2) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :unitWaypointBehavior2, p_unitWaypointBehavior2)
        nil
    end)
  end


  def jm_processWaypoint(this, p_associatedAdvancedRTSGameLayer, p_unitWaypointBehavior2, p_targetLayer, p_size) when is_integer(p_size) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :unitWaypointBehavior2, p_unitWaypointBehavior2)
      JR.lset(f, :targetLayer, p_targetLayer)
      JR.lset(f, :size, p_size)
        nil
    end)
  end


  def jm_processWaypointTracked(this, p_associatedAdvancedRTSGameLayer, p_unitWaypointBehavior2) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :unitWaypointBehavior2, p_unitWaypointBehavior2)
        nil
    end)
  end


  def jm_processWaypointTrackedVisit(this, p_associatedAdvancedRTSGameLayer, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        nil
    end)
  end


  def jm_processWaypointTrackedWithoutProgress(this, p_associatedAdvancedRTSGameLayer, p_reason) when (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :reason, p_reason)
        nil
    end)
  end


  def jm_wander(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        nil
    end)
  end


  def jm_targetDestroyed(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        nil
    end)
  end


  def jm_processTargeting(this, p_associatedAdvancedRTSGameLayer, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
        nil
    end)
  end


  def jm_processTargetingNonWayPoint(this, p_associatedAdvancedRTSGameLayer, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
        nil
    end)
  end


  def jm_removeWaypoint(this, p_associatedAdvancedRTSGameLayer, p_unitWaypointBehavior2, p_waypointLayer, p_reason) when (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :unitWaypointBehavior2, p_unitWaypointBehavior2)
      JR.lset(f, :waypointLayer, p_waypointLayer)
      JR.lset(f, :reason, p_reason)
        nil
    end)
  end


  def jm_removeWaypointList(this, p_associatedAdvancedRTSGameLayer, p_unitWaypointBehavior2, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :unitWaypointBehavior2, p_unitWaypointBehavior2)
      JR.lset(f, :list, p_list)
        nil
    end)
  end


  def jm_removeWaypointClear(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        nil
    end)
  end


  def jm_clearTarget(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        nil
    end)
  end


  def jm_addWaypointFromUser(this, p_associatedAdvancedRTSGameLayer, p_advancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :advancedRTSGameLayer, p_advancedRTSGameLayer)
        nil
    end)
  end


  def jm_targetMovedSoRetarget(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        nil
    end)
  end
end


