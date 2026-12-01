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
# package org.allbinary.game.layer.waypoint

defmodule WorkWaypoint do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: Waypoint
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_visit), do: UnitLayer
  def jparam_type(_), do: nil

def jstatic_ID(), do: JR.static_get(__MODULE__, :ID, fn -> JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [25]) end)
  def jstatic_set_ID(value), do: JR.static_put(__MODULE__, :ID, value)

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


  def jnew(p_ownerLayer) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_ownerLayer)
    this
  end

  def jinit(this, p_ownerLayer) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :ownerLayer, p_ownerLayer)
        Waypoint.jinit(this, JR.lget(f, :ownerLayer), WorkSound.jm_getInstance())
        WorkWaypoint.jinitfields(this)
    end)
  end


  def jm_visit(this, p_unitLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :unitLayer, p_unitLayer)
        if (JR.aget(JR.call(JR.lget(f, :unitLayer), :jm_getGroupInterface, []), 0) != JR.aget(JR.call(JR.get(this, :ownerLayer), :jm_getGroupInterface, []), 0)) do
            throw({:jreturn, nil})
        end
        JR.lset(f, :size, JR.call(JR.call(this, :jm_getConnectedWaypointList, []), :jm_size, []))
        if (JR.lget(f, :size) > 0) do
            JR.lset(f, :occupyList, JR.call(JR.call(JR.get(this, :ownerLayer), :jm_getGeographicMapCellPositionArea, []), :jm_getOccupyingGeographicMapCellPositionList, []))
            JR.lset(f, :outOfResources, true)
            JR.lset(f, :geologicalGeographicMapCellPosition, nil)
            JR.lset(f, :geologicalResource, nil)
            JR.lset(f, :index, JR.call(JR.lget(f, :occupyList), :jm_size, []))
            JR.jfor(fn -> (JR.lpreinc(f, :index, -1) >= 0) end, fn -> nil end, fn ->
                JR.lset(f, :geologicalGeographicMapCellPosition, JR.call(JR.lget(f, :occupyList), :jm_get, [JR.lget(f, :index)]))
                JR.lset(f, :geologicalResource, JR.call(JR.lget(f, :geologicalGeographicMapCellPosition), :jm_getGeologicalResource, []))
                if (JR.call(JR.lget(f, :geologicalResource), :jm_getTotal, []) >= 1) do
                    JR.lset(f, :outOfResources, false)
                    JR.lset(f, :maxResourceLoad, JR.int32(JR.call(JR.lget(f, :unitLayer), :jm_getMaxResourceLoad, [])))
                    JR.call(JR.lget(f, :geologicalResource), :jm_remove, [JR.lget(f, :maxResourceLoad)])
                    JR.call(JR.lget(f, :unitLayer), :jm_setLoad, [JR.lget(f, :maxResourceLoad)])
                end
            end)
            JR.lset(f, :waypointInfoHudPaintable, JR.call(JR.get(this, :ownerLayer), :jm_getHudPaintable, []))
            if (JR.get(this, :ownerLayer) == JR.call(JR.lget(f, :waypointInfoHudPaintable), :jm_getRtsLayer, [])) do
                JR.call(JR.lget(f, :waypointInfoHudPaintable), :jm_updateSelectionInfo, [])
            end
            if !JR.lget(f, :outOfResources) do
                JR.lset(f, :unitWaypointBehavior, JR.call(JR.lget(f, :unitLayer), :jm_getWaypointBehavior, []))
                JR.lset(f, :rtsLayer, nil)
                JR.jwhile(fn -> (JR.call(JR.call(this, :jm_getConnectedWaypointList, []), :jm_size, []) > 0) end, fn ->
                    JR.lset(f, :rtsLayer, JR.call(JR.call(this, :jm_getConnectedWaypointList, []), :jm_get, [0]))
                    if JR.call(JR.lget(f, :rtsLayer), :jm_isDestroyed, []) do
                        JR.call(JR.call(this, :jm_getConnectedWaypointList, []), :jm_remove, [JR.lget(f, :rtsLayer)])
                    else
                        JR.call(JR.lget(f, :unitWaypointBehavior), :jm_insertWaypoint, [0, JR.lget(f, :rtsLayer)])
                        throw(:jbreak)
                    end
                end)
            end
        end
    end)
  end


  def jm_getType(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, 2})
    end)
  end
end


