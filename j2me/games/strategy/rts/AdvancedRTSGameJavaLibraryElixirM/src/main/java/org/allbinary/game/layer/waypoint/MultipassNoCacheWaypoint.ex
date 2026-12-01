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

defmodule MultipassNoCacheWaypoint do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: WaypointBase
  def jinterfaces(), do: [BuildingEventListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setAllBinaryGameLayerManager), do: AllBinaryGameLayerManager
  def jparam_type(:jm_getPathFindingInfo), do: GeographicMapCellPosition
  def jparam_type(:jm_getEndGeographicMapCellPosition), do: GeographicMapCellPosition
  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onBuildingEvent), do: RTSLayerEvent
  def jparam_type(:jm_visit), do: PathFindingLayerInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :ownerLayer, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_ownerLayer, p_sound) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_ownerLayer, p_sound)
    this
  end

  def jinit(this, p_ownerLayer, p_sound) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :ownerLayer, p_ownerLayer)
      JR.lset(f, :sound, p_sound)
        WaypointBase.jinit(this, JR.lget(f, :sound))
        MultipassNoCacheWaypoint.jinitfields(this)
        JR.put(this, :ownerLayer, JR.lget(f, :ownerLayer))
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryGameLayerManager, p_allBinaryGameLayerManager)
        JR.scall(WaypointBase, :jm_setAllBinaryGameLayerManager, [this, JR.lget(f, :allBinaryGameLayerManager)])
    end)
  end


  def jm_releaseCachedPaths(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_getPathFindingInfo(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.lset(f, :startGeographicMapCellPosition, JR.lget(f, :geographicMapCellPosition))
        JR.lset(f, :endGeographicMapCellPosition, JR.call(this, :jm_getEndGeographicMapCellPosition, [JR.lget(f, :startGeographicMapCellPosition)]))
        if (JR.lget(f, :endGeographicMapCellPosition) == nil) do
            throw({:jreturn, PathFindingInfo.jstatic_NULL_PATH_FINDING_INFO()})
        end
        if (JR.lget(f, :startGeographicMapCellPosition) == JR.lget(f, :endGeographicMapCellPosition)) do
            if JR.call(JR.get(this, :ownerLayer), :jm_shouldHandleStartSameAsEnd, []) do
                throw({:jreturn, PathFindingInfo.jstatic_NULL_PATH_FINDING_INFO()})
            else
                throw({:jexception, JR.exception("Exception", "Start should not be End: " <> JR.str(JR.lget(f, :endGeographicMapCellPosition)))})
            end
        end
        JR.lset(f, :geographicMapCompositeInterface, JR.get(this, :allBinaryGameLayerManagerP))
        JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
        JR.lset(f, :raceTrackGeographicMap, JR.lget(f, :geographicMapInterface))
        JR.lset(f, :raceTrackGeographicMapCellTypeFactory, JR.call(JR.lget(f, :raceTrackGeographicMap), :jm_getGeographicMapCellTypeFactory, []))
        JR.lset(f, :customMapGenerator, JR.call(JR.lget(f, :raceTrackGeographicMap), :jm_getCustomMapGenerator, []))
        JR.call(JR.lget(f, :customMapGenerator), :jm_copyMapIntoCustomMap, [])
        JR.lset(f, :customMapArray, JR.call(JR.lget(f, :customMapGenerator), :jm_getCustomMapArray, []))
        JR.aset(JR.aget(JR.lget(f, :customMapArray), JR.call(JR.lget(f, :startGeographicMapCellPosition), :jm_getRow, [])), JR.call(JR.lget(f, :startGeographicMapCellPosition), :jm_getColumn, []), JR.call(JR.lget(f, :raceTrackGeographicMapCellTypeFactory), :jm_getStartType, []))
        JR.aset(JR.aget(JR.lget(f, :customMapArray), JR.call(JR.lget(f, :endGeographicMapCellPosition), :jm_getRow, [])), JR.call(JR.lget(f, :endGeographicMapCellPosition), :jm_getColumn, []), JR.call(JR.lget(f, :raceTrackGeographicMapCellTypeFactory), :jm_getEndType, []))
        JR.lset(f, :pathFindingInfo, JR.call(PathFindingInfoFactory.jm_getInstance(), :jm_getInstancePathFindingInfo, [JR.lget(f, :raceTrackGeographicMap), JR.lget(f, :customMapArray)]))
        throw({:jreturn, JR.lget(f, :pathFindingInfo)})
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
        try do
            if (JR.lget(f, :pathFindingInfo) == nil) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["pathFindingInfo: " <> JR.str(JR.lget(f, :pathFindingInfo)), this, "getPathsList"])
                throw({:jreturn, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, [])})
            end
            JR.lset(f, :geographicMapCompositeInterface, JR.get(this, :allBinaryGameLayerManagerP))
            JR.lset(f, :geographicMapInterface, JR.aget(JR.call(JR.lget(f, :geographicMapCompositeInterface), :jm_getGeographicMapInterface, []), 0))
            JR.lset(f, :list, JR.call(PathGenerator.jm_getInstance(), :jm_createN, [JR.lget(f, :geographicMapInterface), JR.lget(f, :pathFindingInfo), 2, JR.lget(f, :multipassState)]))
            if ((JR.lget(f, :list) != nil) && (JR.lget(f, :list) != JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))) do
                if (JR.call(JR.lget(f, :list), :jm_size, []) < 1) do
                    throw({:jexception, JR.exception("Exception", "Path may have been cleared by clearing caching")})
                end
                throw({:jreturn, JR.lget(f, :list)})
            end
            throw({:jreturn, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, [])})
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, "getPathsList", JR.lget(f, :e)])
            throw({:jreturn, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, [])})
        end
    end)
  end


  def jm_getEndGeographicMapCellPosition(this, p_startGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :startGeographicMapCellPosition, p_startGeographicMapCellPosition)
        JR.lset(f, :endList, JR.call(JR.get(this, :ownerLayer), :jm_getEndGeographicMapCellPositionList, []))
        JR.lset(f, :endGeographicMapCellPosition, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getRandom, [JR.lget(f, :endList)]))
        if (JR.lget(f, :startGeographicMapCellPosition) == JR.lget(f, :endGeographicMapCellPosition)) do
            JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :endList), :jm_size, []) - 1))
            JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
                JR.lset(f, :endGeographicMapCellPosition, JR.call(JR.lget(f, :endList), :jm_get, [JR.lget(f, :index)]))
                if (JR.lget(f, :startGeographicMapCellPosition) != JR.lget(f, :endGeographicMapCellPosition)) do
                    throw(:jbreak)
                end
            end)
        end
        throw({:jreturn, JR.lget(f, :endGeographicMapCellPosition)})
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


  def jm_onBuildingEvent(this, p_event) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :event, p_event)
        nil
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.call(this, :jm_getConnectedWaypointList, []), :jm_clear, [])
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
            JR.lset(f, :unitWaypointBehavior, JR.call(JR.lget(f, :unitLayer), :jm_getWaypointBehavior, []))
            JR.jwhile(fn -> (JR.call(JR.call(this, :jm_getConnectedWaypointList, []), :jm_size, []) > 0) end, fn ->
                JR.lset(f, :rtsLayer, JR.call(JR.call(this, :jm_getConnectedWaypointList, []), :jm_get, [0]))
                if JR.call(JR.lget(f, :rtsLayer), :jm_isDestroyed, []) do
                    JR.call(JR.call(this, :jm_getConnectedWaypointList, []), :jm_remove, [JR.lget(f, :rtsLayer)])
                else
                    JR.call(JR.lget(f, :unitLayer), :jm_handleCost, [JR.get(this, :ownerLayer)])
                    JR.call(JR.lget(f, :unitWaypointBehavior), :jm_insertWaypoint, [0, JR.lget(f, :rtsLayer)])
                    throw(:jbreak)
                end
            end)
        end
    end)
  end
end


