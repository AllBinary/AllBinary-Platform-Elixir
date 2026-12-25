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

  def jrc(), do: 1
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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        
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
        WaypointBase.jinit(this, p_sound)
        MultipassNoCacheWaypoint.jinitfields(this)
        JR.rput(this, :ownerLayer, p_ownerLayer)
    end)
  end


  def jm_setAllBinaryGameLayerManager(this, p_allBinaryGameLayerManager) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(WaypointBase, :jm_setAllBinaryGameLayerManager, [this, p_allBinaryGameLayerManager])
    end)
  end


  def jm_releaseCachedPaths(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getPathFindingInfo(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_startGeographicMapCellPosition = p_geographicMapCellPosition
        l_endGeographicMapCellPosition = JR.call(this, :jm_getEndGeographicMapCellPosition, [l_startGeographicMapCellPosition])
        if (l_endGeographicMapCellPosition == nil) do
            throw({:jreturn, PathFindingInfo.jstatic_NULL_PATH_FINDING_INFO()})
        end
        if (l_startGeographicMapCellPosition == l_endGeographicMapCellPosition) do
            if JR.call(JR.get(this, :ownerLayer), :jm_shouldHandleStartSameAsEnd, []) do
                throw({:jreturn, PathFindingInfo.jstatic_NULL_PATH_FINDING_INFO()})
            else
                throw({:jexception, JR.exception("Exception", "Start should not be End: " <> JR.str(l_endGeographicMapCellPosition))})
            end
        end
        l_geographicMapCompositeInterface = JR.get(this, :allBinaryGameLayerManagerP)
        l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
        l_raceTrackGeographicMap = l_geographicMapInterface
        l_raceTrackGeographicMapCellTypeFactory = JR.call(l_raceTrackGeographicMap, :jm_getGeographicMapCellTypeFactory, [])
        l_customMapGenerator = JR.call(l_raceTrackGeographicMap, :jm_getCustomMapGenerator, [])
        JR.call(l_customMapGenerator, :jm_copyMapIntoCustomMap, [])
        l_customMapArray = JR.call(l_customMapGenerator, :jm_getCustomMapArray, [])
        JR.aset(JR.aget(l_customMapArray, JR.call(l_startGeographicMapCellPosition, :jm_getRow, [])), JR.call(l_startGeographicMapCellPosition, :jm_getColumn, []), JR.call(l_raceTrackGeographicMapCellTypeFactory, :jm_getStartType, []))
        JR.aset(JR.aget(l_customMapArray, JR.call(l_endGeographicMapCellPosition, :jm_getRow, [])), JR.call(l_endGeographicMapCellPosition, :jm_getColumn, []), JR.call(l_raceTrackGeographicMapCellTypeFactory, :jm_getEndType, []))
        l_pathFindingInfo = JR.call(PathFindingInfoFactory.jm_getInstance(), :jm_getInstancePathFindingInfo, [l_raceTrackGeographicMap, l_customMapArray])
        throw({:jreturn, l_pathFindingInfo})
    end)
  end


  def jm_getPathsList(this, p_geographicMapCellPosition, p_pathFindingInfo, p_multipassState) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            if (p_pathFindingInfo == nil) do
                JR.call(JR.get(this, :logUtil), :jm_putF, ["pathFindingInfo: " <> JR.str(p_pathFindingInfo), this, "getPathsList"])
                throw({:jreturn, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, [])})
            end
            l_geographicMapCompositeInterface = JR.get(this, :allBinaryGameLayerManagerP)
            l_geographicMapInterface = JR.aget(JR.call(l_geographicMapCompositeInterface, :jm_getGeographicMapInterface, []), 0)
            l_list = JR.call(PathGenerator.jm_getInstance(), :jm_createN, [l_geographicMapInterface, p_pathFindingInfo, 2, p_multipassState])
            if ((l_list != nil) && (l_list != JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))) do
                if (JR.call(l_list, :jm_size, []) < 1) do
                    throw({:jexception, JR.exception("Exception", "Path may have been cleared by clearing caching")})
                end
                throw({:jreturn, l_list})
            end
            throw({:jreturn, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, [])})
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "getPathsList", JR.lget(f, :e)])
            throw({:jreturn, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, [])})
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_getEndGeographicMapCellPosition(this, p_startGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_endList = JR.call(JR.get(this, :ownerLayer), :jm_getEndGeographicMapCellPositionList, [])
        JR.lset(f, :endGeographicMapCellPosition, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getRandom, [l_endList]))
        if (p_startGeographicMapCellPosition == JR.lget(f, :endGeographicMapCellPosition)) do
            JR.lset(f, :index, JR.int32(JR.call(l_endList, :jm_size, []) - 1))
            JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1, :int32) end, fn ->
                JR.lset(f, :endGeographicMapCellPosition, JR.call(l_endList, :jm_get, [JR.lget(f, :index)]))
                if (p_startGeographicMapCellPosition != JR.lget(f, :endGeographicMapCellPosition)) do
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
      _ = nil
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onBuildingEvent(this, p_event) do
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
        JR.call(JR.call(this, :jm_getConnectedWaypointList, []), :jm_clear, [])
    end)
  end


  def jm_visit(this, p_unitLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.aget(JR.call(p_unitLayer, :jm_getGroupInterface, []), 0) != JR.aget(JR.call(JR.get(this, :ownerLayer), :jm_getGroupInterface, []), 0)) do
            throw({:jreturn, nil})
        end
        l_size = JR.call(JR.call(this, :jm_getConnectedWaypointList, []), :jm_size, [])
        if (l_size > 0) do
            l_unitWaypointBehavior = JR.call(p_unitLayer, :jm_getWaypointBehavior, [])
            JR.jwhile(fn -> (JR.call(JR.call(this, :jm_getConnectedWaypointList, []), :jm_size, []) > 0) end, fn ->
                l_rtsLayer = JR.call(JR.call(this, :jm_getConnectedWaypointList, []), :jm_get, [0])
                if JR.call(l_rtsLayer, :jm_isDestroyed, []) do
                    JR.call(JR.call(this, :jm_getConnectedWaypointList, []), :jm_remove, [l_rtsLayer])
                else
                    JR.call(p_unitLayer, :jm_handleCost, [JR.get(this, :ownerLayer)])
                    JR.call(l_unitWaypointBehavior, :jm_insertWaypoint, [0, l_rtsLayer])
                    throw(:jbreak)
                end
            end)
        end
    end)
  end
end


