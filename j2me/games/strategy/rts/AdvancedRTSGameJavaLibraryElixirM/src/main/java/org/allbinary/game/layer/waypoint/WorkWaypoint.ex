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

  def jrc(), do: 1
  def jsuper(), do: Waypoint
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_visit), do: UnitLayer
  def jparam_type(_), do: nil

def jstatic_ID(), do: JR.static_get(__MODULE__, :ID, fn -> nil end)
  def jstatic_set_ID(value), do: JR.static_put(__MODULE__, :ID, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :ID, fn -> jstatic_set_ID(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [25])) end)
    end)
    nil
  end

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
        Waypoint.jinit(this, p_ownerLayer, WorkSound.jm_getInstance())
        WorkWaypoint.jinitfields(this)
    end)
  end


  def jm_visit(this, p_unitLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.aget(JR.call(p_unitLayer, :jm_getGroupInterface, []), 0) != JR.aget(JR.call(JR.get(this, :ownerLayer), :jm_getGroupInterface, []), 0)) do
            throw({:jreturn, nil})
        end
        l_size = JR.call(JR.call(this, :jm_getConnectedWaypointList, []), :jm_size, [])
        if (l_size > 0) do
            l_occupyList = JR.call(JR.call(JR.get(this, :ownerLayer), :jm_getGeographicMapCellPositionArea, []), :jm_getOccupyingGeographicMapCellPositionList, [])
            JR.lset(f, :outOfResources, true)
            JR.lset(f, :geologicalGeographicMapCellPosition, nil)
            JR.lset(f, :geologicalResource, nil)
            JR.lset(f, :index, JR.call(l_occupyList, :jm_size, []))
            JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
                JR.lset(f, :geologicalGeographicMapCellPosition, JR.call(l_occupyList, :jm_get, [JR.lget(f, :index)]))
                JR.lset(f, :geologicalResource, JR.call(JR.lget(f, :geologicalGeographicMapCellPosition), :jm_getGeologicalResource, []))
                if (JR.call(JR.lget(f, :geologicalResource), :jm_getTotal, []) >= 1) do
                    JR.lset(f, :outOfResources, false)
                    l_maxResourceLoad = JR.int32(JR.call(p_unitLayer, :jm_getMaxResourceLoad, []))
                    JR.call(JR.lget(f, :geologicalResource), :jm_remove, [l_maxResourceLoad])
                    JR.call(p_unitLayer, :jm_setLoad, [l_maxResourceLoad])
                end
            end)
            l_waypointInfoHudPaintable = JR.call(JR.get(this, :ownerLayer), :jm_getHudPaintable, [])
            if (JR.get(this, :ownerLayer) == JR.call(l_waypointInfoHudPaintable, :jm_getRtsLayer, [])) do
                JR.call(l_waypointInfoHudPaintable, :jm_updateSelectionInfo, [])
            end
            if !JR.lget(f, :outOfResources) do
                l_unitWaypointBehavior = JR.call(p_unitLayer, :jm_getWaypointBehavior, [])
                JR.lset(f, :rtsLayer, nil)
                JR.jwhile(fn -> (JR.call(JR.call(this, :jm_getConnectedWaypointList, []), :jm_size, []) > 0) end, fn ->
                    JR.lset(f, :rtsLayer, JR.call(JR.call(this, :jm_getConnectedWaypointList, []), :jm_get, [0]))
                    if JR.call(JR.lget(f, :rtsLayer), :jm_isDestroyed, []) do
                        JR.call(JR.call(this, :jm_getConnectedWaypointList, []), :jm_remove, [JR.lget(f, :rtsLayer)])
                    else
                        JR.call(l_unitWaypointBehavior, :jm_insertWaypoint, [0, JR.lget(f, :rtsLayer)])
                        throw(:jbreak)
                    end
                end)
            end
        end
    end)
  end


  def jm_getType(this) do
    _ = this
    2
  end
end


