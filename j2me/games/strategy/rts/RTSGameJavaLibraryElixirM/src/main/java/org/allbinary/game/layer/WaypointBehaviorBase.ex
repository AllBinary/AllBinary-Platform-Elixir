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

defmodule WaypointBehaviorBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [TickableInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processTick), do: AllBinaryLayerManager
  def jparam_type(:jm_setWaypoint), do: WaypointBase
  def jparam_type(:jm_setWaypointPathsList), do: BasicArrayList
  def jparam_type(:jm_setTarget), do: PathFindingLayerInterface
  def jparam_type(:jm_updatePathOnTargetMove), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :ownedWaypointList, nil)
    JR.put(this, :waypointOverridesAttacking, false)
    JR.put(this, :waypoint, nil)
    JR.put(this, :steeringVisitorList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.put(this, :waypointOverridesAttacking, true)
        JR.put(this, :waypoint, WaypointBase.jstatic_NULL_WAYPOINT_BASE())
        JR.put(this, :steeringVisitorList, BasicArrayListD.jnew())
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :ownedWaypointList, BasicArrayListS.jnew(1))
    end)
  end


  def jm_getName(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.class_name(this)})
    end)
  end


  def jm_isRunning(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, false})
    end)
  end


  def jm_processTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryLayerManager, p_allBinaryLayerManager)
        nil
    end)
  end


  def jm_getOwnedWaypointList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :ownedWaypointList)})
    end)
  end


  def jm_getWaypoint(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :waypoint)})
    end)
  end


  def jm_setWaypoint(this, p_waypoint) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :waypoint, p_waypoint)
        JR.put(this, :waypoint, JR.lget(f, :waypoint))
    end)
  end


  def jm_getSteeringVisitorList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :steeringVisitorList)})
    end)
  end


  def jm_getMovementLogicAsString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_isWaypointListEmptyOrOnlyTargets(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_isInSensorRange(this, p_layerInterface, p_targetDistance) when is_integer(p_targetDistance) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :targetDistance, p_targetDistance)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getCurrentTargetLayerInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getCurrentTargetingStateString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_isTrackingWaypoint(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getCurrentPathGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getCurrentGeographicMapCellHistory(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_isWaypointOverridesAttacking(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :waypointOverridesAttacking)})
    end)
  end


  def jm_getNextUnvisitedPathGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_needToMove(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_setWaypointPathsList(this, p_waypointPathsList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :waypointPathsList, p_waypointPathsList)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_getWaypointPathsList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_setTarget(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerInterface, p_layerInterface)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_setTargetWithDistance(this, p_layerInterface, p_anotherTargetDistance) when is_integer(p_anotherTargetDistance) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :anotherTargetDistance, p_anotherTargetDistance)
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_clearTarget(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_updatePathOnTargetMove(this, p_reason) when (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :reason, p_reason)
        nil
    end)
  end
end


