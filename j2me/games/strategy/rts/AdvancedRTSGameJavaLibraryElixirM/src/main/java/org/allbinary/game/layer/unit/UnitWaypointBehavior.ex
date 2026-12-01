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
# package org.allbinary.game.layer.unit

defmodule UnitWaypointBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: WaypointBehaviorBase
  def jinterfaces(), do: [WaypointEventListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onEvent), do: AllBinaryEventObject
  def jparam_type(:jm_onWaypointEvent), do: RTSLayerEvent
  def jparam_type(:jm_addWaypointFromUser), do: AdvancedRTSGameLayer
  def jparam_type(:jm_addWaypointFromBuilding), do: AdvancedRTSGameLayer
  def jparam_type(:jm_setRandomGeographicMapCellHistory), do: BasicArrayList
  def jparam_type(:jm_setGeographicMapCellHistoryPath), do: BasicArrayList
  def jparam_type(:jm_moveAwayFromBuilding), do: BuildingLayer
  def jparam_type(:jm_setWaypointPathsList), do: BasicArrayList
  def jparam_type(:jm_setLastPathGeographicMapCellPosition), do: GeographicMapCellPosition
  def jparam_type(:jm_setCurrentPathGeographicMapCellPosition), do: GeographicMapCellPosition
  def jparam_type(:jm_setSensorAction), do: SensorAction
  def jparam_type(:jm_setCurrentTargetLayerInterface), do: CollidableDestroyableDamageableLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :commonSeps, nil)
    JR.put(this, :unitWaypointStrings, nil)
    JR.put(this, :longWeaponRange, 0)
    JR.put(this, :sensorAction, nil)
    JR.put(this, :completeTimeDelayHelper, nil)
    JR.put(this, :currentGeographicMapCellHistoryP, nil)
    JR.put(this, :lastPathGeographicMapCellPosition, nil)
    JR.put(this, :currentPathGeographicMapCellPosition, nil)
    JR.put(this, :FAKE_WAYPOINT_LAYER, nil)
    JR.put(this, :targetList, nil)
    JR.put(this, :possibleTargetList, nil)
    JR.put(this, :associatedAdvancedRTSGameLayer, nil)
    JR.put(this, :moving, false)
    JR.put(this, :movingFromStopped, false)
    JR.put(this, :waypointPathsListP, nil)
    JR.put(this, :currentTargetDistance, 0)
    JR.put(this, :currentTargetLayerInterfaceP, nil)
    JR.put(this, :trackingWaypoint, false)
    JR.put(this, :repeatedToLong, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.put(this, :unitWaypointStrings, UnitWaypointStrings.jm_getInstance())
        JR.put(this, :longWeaponRange, 0)
        JR.put(this, :sensorAction, JR.get(SensorActionFactory.jm_getInstance(), :ATTACK))
        
        
        JR.put(this, :lastPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.put(this, :currentPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        
        
        
        
        JR.put(this, :moving, false)
        JR.put(this, :movingFromStopped, false)
        JR.put(this, :waypointPathsListP, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, []))
        JR.put(this, :currentTargetDistance, J.Integer.jstatic_MAX_VALUE())
        JR.put(this, :currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.jm_getNullInstance())
        
        JR.put(this, :repeatedToLong, TimeDelayHelper.jnew(22000))
    nil
  end


  def jnew(p_associatedAdvancedRTSGameLayer, p_fakeWaypoint) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_associatedAdvancedRTSGameLayer, p_fakeWaypoint)
    this
  end

  def jinit(this, p_associatedAdvancedRTSGameLayer, p_fakeWaypoint) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :fakeWaypoint, p_fakeWaypoint)
      WaypointBehaviorBase.jinit(this)
      jinitfields(this)
        JR.put(this, :associatedAdvancedRTSGameLayer, JR.lget(f, :associatedAdvancedRTSGameLayer))
        JR.put(this, :completeTimeDelayHelper, TimeDelayHelper.jnew(30000))
        JR.put(this, :targetList, BasicArrayListD.jnew())
        JR.put(this, :possibleTargetList, BasicArrayListD.jnew())
        JR.call(this, :jm_setWaypointPathsList, [JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getImmutableInstance, [])])
        JR.put(this, :currentGeographicMapCellHistoryP, GeographicMapCellHistory.jnew())
        JR.put(this, :FAKE_WAYPOINT_LAYER, JR.lget(f, :fakeWaypoint))
    end)
  end


  def jm_initRange(this, p_weaponRange) when is_integer(p_weaponRange) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :weaponRange, p_weaponRange)
        JR.put(this, :longWeaponRange, div(JR.lget(f, :weaponRange), 2))
    end)
  end

  def jm_initRange(this, a1), do: JR.scall(WaypointBehaviorBase, :jm_initRange, [this, a1])


  def jm_onEvent(this, p_eventObject) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :eventObject, p_eventObject)
        ForcedLogUtil.jm_log(JR.get(EventStrings.jm_getInstance(), :PERFORMANCE_MESSAGE), this)
    end)
  end


  def jm_onWaypointEvent(this, p_event) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :event, p_event)
        JR.lset(f, :advancedRTSGameLayer, JR.call(JR.lget(f, :event), :jm_getRtsLayer, []))
        JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypointLogHelperP), :jm_onWaypointEvent, [JR.get(this, :associatedAdvancedRTSGameLayer), JR.lget(f, :advancedRTSGameLayer)])
        if JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_isSelected, []) do
            JR.call(this, :jm_addWaypointFromUser, [JR.lget(f, :advancedRTSGameLayer)])
        else
            if JR.call(JR.lget(f, :advancedRTSGameLayer), :jm_shouldAddWaypointFromBuilding, []) do
            JR.call(this, :jm_addWaypointFromBuilding, [JR.lget(f, :advancedRTSGameLayer)])
        end
        end
    end)
  end


  def jm_addWaypointFromUser(this, p_advancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :advancedRTSGameLayer, p_advancedRTSGameLayer)
        nil
    end)
  end


  def jm_addWaypointFromBuilding(this, p_advancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :advancedRTSGameLayer, p_advancedRTSGameLayer)
        if ((JR.lget(f, :advancedRTSGameLayer) == JR.call(PrimaryWaypointHelper.jm_getInstance(), :jm_getWaypointLayer, [])) || (JR.call(JR.lget(f, :advancedRTSGameLayer), :jm_getParentLayer, []) == JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getParentLayer, []))) do
            if !JR.call(JR.get(this, :targetList), :jm_contains, [JR.lget(f, :advancedRTSGameLayer)]) do
                JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypointLogHelperP), :jm_addWaypointFromBuilding, [JR.get(this, :associatedAdvancedRTSGameLayer), JR.lget(f, :advancedRTSGameLayer)])
                if JR.call(JR.lget(f, :advancedRTSGameLayer), :jm_isDestroyed, []) do
                    throw({:jexception, JR.exception("Exception", "Trying to add a dead: " <> JR.str(JR.lget(f, :advancedRTSGameLayer)))})
                end
                JR.call(JR.get(this, :targetList), :jm_add, [JR.lget(f, :advancedRTSGameLayer)])
                JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypointLogHelperP), :jm_addWaypointFromBuildingList, [JR.get(this, :associatedAdvancedRTSGameLayer), JR.lget(f, :advancedRTSGameLayer), JR.get(this, :targetList)])
            end
        end
    end)
  end


  def jm_isWaypointListEmptyOrOnlyTargets(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, false})
    end)
  end


  def jm_insertWaypoint(this, p_index, p_rtsLayer) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :index, p_index)
      JR.lset(f, :rtsLayer, p_rtsLayer)
        if JR.call(this, :jm_canInsertWaypoint, [JR.lget(f, :index), JR.lget(f, :rtsLayer)]) do
            JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypointLogHelperP), :jm_insertWaypoint, [JR.get(this, :associatedAdvancedRTSGameLayer), JR.lget(f, :index), JR.lget(f, :rtsLayer), JR.call(this, :jm_getName, [])])
            if JR.call(JR.lget(f, :rtsLayer), :jm_isDestroyed, []) do
                throw({:jexception, JR.exception("Exception", "Trying to add a dead: " <> JR.str(JR.lget(f, :rtsLayer)))})
            end
            JR.call(JR.get(this, :targetList), :jm_addAt, [JR.lget(f, :index), JR.lget(f, :rtsLayer)])
            JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypointLogHelperP), :jm_insertWaypointList, [JR.get(this, :associatedAdvancedRTSGameLayer), JR.lget(f, :index), JR.lget(f, :rtsLayer), JR.call(this, :jm_getName, []), JR.get(this, :targetList)])
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end

  def jm_insertWaypoint(this, a1, a2), do: JR.scall(WaypointBehaviorBase, :jm_insertWaypoint, [this, a1, a2])


  def jm_move(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.call(this, :jm_isMoving, []) do
            JR.call(this, :jm_setMovingFromStopped, [false])
        else
            JR.call(this, :jm_setMovingFromStopped, [true])
        end
        JR.call(this, :jm_setMoving, [false])
    end)
  end


  def jm_setRandomGeographicMapCellHistory(this, p_pathsList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathsList, p_pathsList)
        JR.lset(f, :size, JR.call(JR.lget(f, :pathsList), :jm_size, []))
        JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypointLogHelperP), :jm_setRandomGeographicMapCellHistoryList, [JR.get(this, :associatedAdvancedRTSGameLayer), JR.lget(f, :pathsList)])
        if (JR.lget(f, :size) > 0) do
            JR.lset(f, :geographicMapCellPositionBasicArrayList, JR.call(BasicArrayListUtil.jm_getInstance(), :jm_getRandom, [JR.lget(f, :pathsList)]))
            JR.call(this, :jm_setGeographicMapCellHistoryPath, [JR.lget(f, :geographicMapCellPositionBasicArrayList)])
        end
    end)
  end


  def jm_setGeographicMapCellHistoryPath(this, p_geographicMapCellPositionBasicArrayList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPositionBasicArrayList, p_geographicMapCellPositionBasicArrayList)
        JR.put(this, :lastPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        if JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :showMoreCaptionStates) do
            JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings), :PATHING), JR.get(BasicColorFactory.jm_getInstance(), :GREEN)])
        end
        JR.call(JR.get(this, :currentGeographicMapCellHistoryP), :jm_init, [])
        JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_init, [JR.get(this, :currentGeographicMapCellHistoryP), JR.lget(f, :geographicMapCellPositionBasicArrayList)])
        JR.call(this, :jm_setTrackingWaypoint, [true])
        JR.call(JR.call(this, :jm_getCompleteTimeDelayHelper, []), :jm_setStartTimeTNT, [])
    end)
  end


  def jm_canInsertWaypoint(this, p_index, p_rtsLayer) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :index, p_index)
      JR.lset(f, :rtsLayer, p_rtsLayer)
        if (JR.call(JR.get(this, :targetList), :jm_size, []) > 4) do
            nil
        else
            if JR.call(JR.get(this, :targetList), :jm_contains, [JR.lget(f, :rtsLayer)]) do
            nil
        else
            throw({:jreturn, true})
        end
        end
        throw({:jreturn, false})
    end)
  end

  def jm_canInsertWaypoint(this, a1, a2), do: JR.scall(WaypointBehaviorBase, :jm_canInsertWaypoint, [this, a1, a2])


  def jm_addBuildingChase(this, p_allbinaryLayer, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allbinaryLayer, p_allbinaryLayer)
      JR.lset(f, :cellPosition, p_cellPosition)
        nil
    end)
  end


  def jm_moveAwayFromBuilding(this, p_buildingLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :buildingLayer, p_buildingLayer)
        JR.lset(f, :geographicMapCellPosition, JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCurrentGeographicMapCellPosition, []))
        JR.lset(f, :list, JR.call(JR.get(JR.lget(f, :buildingLayer), :geographicMapCellPositionAreaBase), :jm_getOccupyingGeographicMapCellPositionList, []))
        if JR.call(JR.lget(f, :list), :jm_contains, [JR.lget(f, :geographicMapCellPosition)]) do
            if JR.call(this, :jm_insertWaypoint, [0, JR.get(this, :FAKE_WAYPOINT_LAYER)]) do
                JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypointLogHelperP), :jm_moveAwayFromBuilding, [JR.get(this, :associatedAdvancedRTSGameLayer)])
                JR.call(this, :jm_setCurrentTargetLayerInterface, [JR.get(this, :FAKE_WAYPOINT_LAYER)])
                JR.lset(f, :pathsList, JR.call(JR.lget(f, :buildingLayer), :jm_getMoveOutOfBuildAreaPath, [JR.lget(f, :geographicMapCellPosition)]))
                JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_setClosestGeographicMapCellHistory, [JR.lget(f, :pathsList)])
            end
        end
    end)
  end


  def jm_needToMove(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypointLogHelperP), :jm_needToMove, [JR.get(this, :associatedAdvancedRTSGameLayer), this])
        if ((JR.call(this, :jm_isTrackingWaypoint, []) || (JR.get(this, :sensorAction) == JR.get(SensorActionFactory.jm_getInstance(), :EVADE))) || (((JR.get(this, :currentTargetLayerInterfaceP) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) && (JR.call(this, :jm_getCurrentTargetDistance, []) >= JR.add(JR.get(this, :longWeaponRange), JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_getHalfHeight, [])))))) do
            JR.call(JR.get(this, :repeatedToLong), :jm_setStartTimeTNT, [])
            throw({:jreturn, true})
        end
        if JR.call(JR.get(this, :repeatedToLong), :jm_isTimeTNT, []) do
            JR.lset(f, :message, "Repeating too long: " <> JR.str(JR.call(this, :jm_getMovementLogicAsString, [])))
            ForcedLogUtil.jm_log(JR.lget(f, :message), JR.get(this, :associatedAdvancedRTSGameLayer))
        end
        throw({:jreturn, false})
    end)
  end


  def jm_getMovementLogicAsString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, ["isTrackingWaypoint: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendboolean, [JR.call(this, :jm_isTrackingWaypoint, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" sensorAction: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :sensorAction), :name)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" getCurrentTargetLayerInterface: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.get(this, :currentTargetLayerInterfaceP)])])
        if (JR.get(this, :currentTargetLayerInterfaceP) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Target Range: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(this, :jm_getCurrentTargetDistance, [])])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [" >= "])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.int32(JR.add(JR.get(this, :longWeaponRange), JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_getHalfHeight, [])))])
        end
        throw({:jreturn, JR.call(JR.lget(f, :stringBuffer), :jm_toString, [])})
    end)
  end


  def jm_isMovingFromStopped(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :movingFromStopped)})
    end)
  end


  def jm_setMovingFromStopped(this, p_movingFromStopped) when is_boolean(p_movingFromStopped) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :movingFromStopped, p_movingFromStopped)
        JR.put(this, :movingFromStopped, JR.lget(f, :movingFromStopped))
    end)
  end

  def jm_setMovingFromStopped(this, a1), do: JR.scall(WaypointBehaviorBase, :jm_setMovingFromStopped, [this, a1])


  def jm_setWaypointPathsList(this, p_waypointPathsList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :waypointPathsList, p_waypointPathsList)
        JR.put(this, :waypointPathsListP, JR.lget(f, :waypointPathsList))
    end)
  end


  def jm_getWaypointPathsList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :waypointPathsListP)})
    end)
  end


  def jm_isMoving(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :moving)})
    end)
  end


  def jm_setMoving(this, p_moving) when is_boolean(p_moving) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :moving, p_moving)
        JR.put(this, :moving, JR.lget(f, :moving))
    end)
  end

  def jm_setMoving(this, a1), do: JR.scall(WaypointBehaviorBase, :jm_setMoving, [this, a1])


  def jm_isTrackingWaypoint(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :trackingWaypoint)})
    end)
  end


  def jm_getPossibleTargetList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :possibleTargetList)})
    end)
  end


  def jm_setLastPathGeographicMapCellPosition(this, p_lastPathGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :lastPathGeographicMapCellPosition, p_lastPathGeographicMapCellPosition)
        JR.put(this, :lastPathGeographicMapCellPosition, JR.lget(f, :lastPathGeographicMapCellPosition))
    end)
  end


  def jm_getLastPathGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :lastPathGeographicMapCellPosition)})
    end)
  end


  def jm_setCurrentPathGeographicMapCellPosition(this, p_currentPathGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :currentPathGeographicMapCellPosition, p_currentPathGeographicMapCellPosition)
        JR.put(this, :currentPathGeographicMapCellPosition, JR.lget(f, :currentPathGeographicMapCellPosition))
    end)
  end


  def jm_getCurrentPathGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :currentPathGeographicMapCellPosition)})
    end)
  end


  def jm_setSensorAction(this, p_sensorAction) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :sensorAction, p_sensorAction)
        JR.put(this, :sensorAction, JR.lget(f, :sensorAction))
    end)
  end


  def jm_getSensorAction(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :sensorAction)})
    end)
  end


  def jm_setCurrentTargetLayerInterface(this, p_currentTargetLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :currentTargetLayerInterface, p_currentTargetLayerInterface)
        JR.put(this, :currentTargetLayerInterfaceP, JR.lget(f, :currentTargetLayerInterface))
    end)
  end


  def jm_getCurrentTargetLayerInterface(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :currentTargetLayerInterfaceP)})
    end)
  end


  def jm_setCurrentTargetDistance(this, p_currentTargetDistance) when is_integer(p_currentTargetDistance) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :currentTargetDistance, p_currentTargetDistance)
        JR.put(this, :currentTargetDistance, JR.lget(f, :currentTargetDistance))
    end)
  end

  def jm_setCurrentTargetDistance(this, a1), do: JR.scall(WaypointBehaviorBase, :jm_setCurrentTargetDistance, [this, a1])


  def jm_getCurrentTargetDistance(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :currentTargetDistance)})
    end)
  end


  def jm_getCompleteTimeDelayHelper(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :completeTimeDelayHelper)})
    end)
  end


  def jm_getCurrentGeographicMapCellHistory(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :currentGeographicMapCellHistoryP)})
    end)
  end


  def jm_setTrackingWaypoint(this, p_trackingWaypoint) when is_boolean(p_trackingWaypoint) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :trackingWaypoint, p_trackingWaypoint)
        JR.put(this, :trackingWaypoint, JR.lget(f, :trackingWaypoint))
    end)
  end

  def jm_setTrackingWaypoint(this, a1), do: JR.scall(WaypointBehaviorBase, :jm_setTrackingWaypoint, [this, a1])
end


