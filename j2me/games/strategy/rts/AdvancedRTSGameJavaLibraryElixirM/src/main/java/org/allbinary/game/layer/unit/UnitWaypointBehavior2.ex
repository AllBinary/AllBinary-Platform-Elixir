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

defmodule UnitWaypointBehavior2 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: UnitWaypointBehavior
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_processTick), do: AllBinaryLayerManager
  def jparam_type(:jm_onEnemyMovement), do: AdvancedRTSGameLayer
  def jparam_type(:jm_setGeographicMapCellHistoryPath), do: BasicArrayList
  def jparam_type(:jm_visitIfAtMidPoint), do: GeographicMapCellPosition
  def jparam_type(:jm_setWaypointPath), do: AdvancedRTSGameLayer
  def jparam_type(:jm_runWaypointPathTask), do: AdvancedRTSGameLayer
  def jparam_type(:jm_addWaypointFromUser), do: AdvancedRTSGameLayer
  def jparam_type(_), do: nil

def jstatic_runningWaypointPathList(), do: JR.static_get(__MODULE__, :runningWaypointPathList, fn -> BasicArrayListD.jnew() end)
  def jstatic_set_runningWaypointPathList(value), do: JR.static_put(__MODULE__, :runningWaypointPathList, value)
def jstatic_TARGET_DISTANCE(), do: JR.static_get(__MODULE__, :TARGET_DISTANCE, fn -> "Target Distance" end)
  def jstatic_set_TARGET_DISTANCE(value), do: JR.static_put(__MODULE__, :TARGET_DISTANCE, value)
def jstatic_TARGET_LAYER(), do: JR.static_get(__MODULE__, :TARGET_LAYER, fn -> "Target Layer" end)
  def jstatic_set_TARGET_LAYER(value), do: JR.static_put(__MODULE__, :TARGET_LAYER, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :unitWaypointStrings, nil)
    JR.put(this, :basicColorFactory, nil)
    JR.put(this, :layerDistanceUtil, nil)
    JR.put(this, :pathFindingThreadPool, nil)
    JR.put(this, :progressTimeDelayHelper, nil)
    JR.put(this, :wanderPathsList, nil)
    JR.put(this, :waypointPathRunnable, nil)
    JR.put(this, :sensorRange, 0)
    JR.put(this, :closeRange, 0)
    JR.put(this, :nextUnvisitedPathGeographicMapCellPosition, nil)
    JR.put(this, :afterNextUnvisitedPathGeographicMapCellPosition, nil)
    JR.put(this, :waitingOnTargetPath, false)
    JR.put(this, :waitingOnWaypointPath, false)
    JR.put(this, :targetWithoutCachedPathLayerInterface, nil)
    JR.put(this, :buildingSteeringVisitor, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :unitWaypointStrings, UnitWaypointStrings.jm_getInstance())
        JR.put(this, :basicColorFactory, BasicColorFactory.jm_getInstance())
        JR.put(this, :layerDistanceUtil, LayerDistanceUtil.jm_getInstance())
        JR.put(this, :pathFindingThreadPool, PathFindingThreadPool.jm_getInstance())
        
        
        
        JR.put(this, :sensorRange, 0)
        JR.put(this, :closeRange, 0)
        JR.put(this, :nextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.put(this, :afterNextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        
        
        JR.put(this, :targetWithoutCachedPathLayerInterface, CollidableDestroyableDamageableLayer.jm_getNullInstance())
        JR.put(this, :buildingSteeringVisitor, BuildingSteeringVisitor.jnew())
    nil
  end


  def jnew(p_ownerAdvancedRTSGameLayer, p_fakeWaypoint) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_ownerAdvancedRTSGameLayer, p_fakeWaypoint)
    this
  end

  def jinit(this, p_ownerAdvancedRTSGameLayer, p_fakeWaypoint) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.lset(f, :ownerAdvancedRTSGameLayer, p_ownerAdvancedRTSGameLayer)
      JR.lset(f, :fakeWaypoint, p_fakeWaypoint)
        UnitWaypointBehavior.jinit(this, JR.lget(f, :ownerAdvancedRTSGameLayer), JR.lget(f, :fakeWaypoint))
        UnitWaypointBehavior2.jinitfields(this)
        JR.put(this, :progressTimeDelayHelper, TimeDelayHelper.jnew(5000))
        JR.put(this, :wanderPathsList, BasicArrayListD.jnew())
        JR.lset(f, :features, Features.jm_getInstance())
        JR.put(this, :waypointPathRunnable, (if J2MEUtil.jm_isHTML(), do: MultipassWaypointPathRunnable.jnew(), else: WaypointPathRunnable.jnew()))
    end)
  end


  def jm_initRange(this, p_weaponRange) when is_integer(p_weaponRange) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :weaponRange, p_weaponRange)
        JR.scall(UnitWaypointBehavior, :jm_initRange, [this, JR.lget(f, :weaponRange)])
        JR.put(this, :closeRange, JR.lget(f, :weaponRange))
        JR.put(this, :sensorRange, JR.int32(JR.lget(f, :weaponRange) * 4))
        JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_initRange, [JR.get(this, :associatedAdvancedRTSGameLayer), JR.get(this, :closeRange), JR.get(this, :sensorRange)])
    end)
  end

  def jm_initRange(this, a1), do: JR.scall(UnitWaypointBehavior, :jm_initRange, [this, a1])


  def jm_getNextUnvisitedPathGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :nextUnvisitedPathGeographicMapCellPosition)})
    end)
  end


  def jm_isRunning(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.call(JR.get(this, :waypointPathRunnable), :jm_isRunning, []) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_processTick(this, p_allBinaryLayerManager) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allBinaryLayerManager, p_allBinaryLayerManager)
        if JR.call(JR.get(this, :waypointPathRunnable), :jm_isRunning, []) do
            if (JR.get(this, :waypointPathsListP) != UnitWaypointBehavior2.jstatic_runningWaypointPathList()) do
                JR.call(JR.get(this, :waypointPathRunnable), :jm_setRunning, [false])
                if JR.get(this, :waitingOnTargetPath) do
                    JR.call(this, :jm_setTargetPath, [])
                else
                    if JR.get(this, :waitingOnWaypointPath) do
                    JR.call(this, :jm_setWaypointPath, [JR.call(JR.get(this, :waypointPathRunnable), :jm_getTargetLayer, [])])
                else
                    throw({:jexception, JR.exception("Exception", "Should not happen")})
                end
                end
            else
                throw({:jreturn, nil})
            end
        end
        JR.call(this, :jm_processTargetList, [])
        if !JR.call(JR.get(this, :waypointPathRunnable), :jm_isRunning, []) do
            JR.call(this, :jm_processWaypoint, [])
        else
            throw({:jreturn, nil})
        end
        if !JR.call(JR.get(this, :waypointPathRunnable), :jm_isRunning, []) do
            JR.call(this, :jm_processTargeting, [])
        else
            throw({:jreturn, nil})
        end
        if !JR.call(JR.get(this, :waypointPathRunnable), :jm_isRunning, []) do
            JR.call(this, :jm_teleportIfNoProgress, [])
        else
            throw({:jreturn, nil})
        end
    end)
  end


  def jm_onEnemyMovement(this, p_layerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerInterface, p_layerInterface)
        JR.lset(f, :anotherTargetDistance, JR.call(JR.get(this, :layerDistanceUtil), :jm_getDistance, [JR.get(this, :associatedAdvancedRTSGameLayer), JR.lget(f, :layerInterface)]))
        if (JR.lget(f, :layerInterface) == JR.get(this, :currentTargetLayerInterfaceP)) do
            JR.call(this, :jm_setCurrentTargetDistance, [JR.lget(f, :anotherTargetDistance)])
        else
            JR.call(this, :jm_processPossibleTarget, [JR.lget(f, :layerInterface), JR.lget(f, :anotherTargetDistance)])
        end
    end)
  end


  def jm_processPossibleTarget(this, p_layerInterface, p_anotherTargetDistance) when is_integer(p_anotherTargetDistance) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :anotherTargetDistance, p_anotherTargetDistance)
        JR.lset(f, :isShorterThanCurrentTargetDistance, (JR.call(this, :jm_getCurrentTargetDistance, []) > JR.lget(f, :anotherTargetDistance)))
        JR.lset(f, :isCurrentTargetDestroyed, ((JR.get(this, :currentTargetLayerInterfaceP) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) && JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_isDestroyed, [])))
        JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_processPossibleTarget, [JR.get(this, :associatedAdvancedRTSGameLayer), this, JR.lget(f, :layerInterface), JR.lget(f, :anotherTargetDistance), JR.lget(f, :isShorterThanCurrentTargetDistance), JR.lget(f, :isCurrentTargetDestroyed)])
        if ((JR.call(this, :jm_isWaypointListEmptyOrOnlyTargets, []) && JR.call(this, :jm_isInSensorRange, [JR.lget(f, :layerInterface), JR.lget(f, :anotherTargetDistance)])) && ((JR.lget(f, :isShorterThanCurrentTargetDistance) || JR.lget(f, :isCurrentTargetDestroyed)))) do
            JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_processSetTarget, [JR.get(this, :associatedAdvancedRTSGameLayer), this, JR.lget(f, :layerInterface), JR.lget(f, :anotherTargetDistance)])
            JR.call(this, :jm_setTarget, [JR.lget(f, :layerInterface), JR.lget(f, :anotherTargetDistance)])
        else
            if (JR.call(this, :jm_isCloseRange, [JR.lget(f, :layerInterface), JR.lget(f, :anotherTargetDistance)]) && ((JR.lget(f, :isShorterThanCurrentTargetDistance) || JR.lget(f, :isCurrentTargetDestroyed)))) do
            JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_processPossibleTargetCloser, [JR.get(this, :associatedAdvancedRTSGameLayer), this, JR.lget(f, :layerInterface), JR.lget(f, :anotherTargetDistance)])
            JR.call(this, :jm_setTarget, [JR.lget(f, :layerInterface), JR.lget(f, :anotherTargetDistance)])
        end
        end
    end)
  end

  def jm_processPossibleTarget(this, a1, a2), do: JR.scall(UnitWaypointBehavior, :jm_processPossibleTarget, [this, a1, a2])


  def jm_teleportIfNoProgress(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.call(this, :jm_isTrackingWaypoint, []) || JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getParentLayer, []), :jm_isDestroyed, [])) do
            if (JR.call(JR.get(this, :progressTimeDelayHelper), :jm_isTimeTNT, []) && (JR.get(this, :nextUnvisitedPathGeographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) do
                JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_teleportTo, [JR.get(this, :nextUnvisitedPathGeographicMapCellPosition)])
            end
            if JR.call(JR.call(this, :jm_getCompleteTimeDelayHelper, []), :jm_isTimeTNT, []) do
                JR.lset(f, :geographicMapCellPosition, JR.call(JR.call(JR.get(this, :currentGeographicMapCellHistoryP), :jm_getTracked, []), :jm_get, [(JR.call(JR.get(this, :currentGeographicMapCellHistoryP), :jm_getSize, []) - 1)]))
                JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_teleportTo, [JR.lget(f, :geographicMapCellPosition)])
            end
        end
    end)
  end


  def jm_setTarget(this, p_layerInterface, p_anotherTargetDistance) when is_integer(p_anotherTargetDistance) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :anotherTargetDistance, p_anotherTargetDistance)
        JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_setTarget, [JR.get(this, :associatedAdvancedRTSGameLayer), this, JR.lget(f, :layerInterface), JR.lget(f, :anotherTargetDistance)])
        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings), :TARGET), JR.get(BasicColorFactory.jm_getInstance(), :GREEN)])
        JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_setLoad, [0])
        JR.call(this, :jm_setCurrentTargetDistance, [JR.lget(f, :anotherTargetDistance)])
        JR.call(this, :jm_setCurrentTargetLayerInterface, [JR.lget(f, :layerInterface)])
        JR.call(this, :jm_setTrackingWaypoint, [false])
        JR.call(JR.get(this, :targetList), :jm_clear, [])
        if (!JR.call(this, :jm_isCloseRange, [JR.lget(f, :layerInterface), JR.lget(f, :anotherTargetDistance)]) && JR.call(this, :jm_canInsertWaypoint, [0, JR.get(this, :currentTargetLayerInterfaceP)])) do
            JR.lset(f, :geographicMapCellPosition, JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCurrentGeographicMapCellPosition, []))
            JR.lset(f, :pathFindingLayerInterface, (JR.get(this, :currentTargetLayerInterfaceP)))
            JR.lset(f, :waypoint, JR.call(JR.call(JR.lget(f, :pathFindingLayerInterface), :jm_getWaypointBehavior, []), :jm_getWaypoint, []))
            JR.lset(f, :list, JR.call(JR.lget(f, :waypoint), :jm_getPathsListFromCacheOnly, [JR.lget(f, :geographicMapCellPosition)]))
            JR.call(this, :jm_setWaypointPathsList, [JR.lget(f, :list)])
            if (JR.get(this, :waypointPathsListP) == nil) do
                JR.put(this, :targetWithoutCachedPathLayerInterface, JR.get(this, :currentTargetLayerInterfaceP))
            else
                if (JR.call(JR.get(this, :waypointPathsListP), :jm_size, []) != 0) do
                JR.call(this, :jm_setTargetPath, [])
            end
            end
        end
    end)
  end

  def jm_setTarget(this, a1, a2), do: JR.scall(UnitWaypointBehavior, :jm_setTarget, [this, a1, a2])


  def jm_setTargetPath(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.get(this, :currentTargetLayerInterfaceP) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            if JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_isDestroyed, []) do
                JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_setTargetPath, [JR.get(this, :associatedAdvancedRTSGameLayer)])
                JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings), :KILL), JR.get(JR.get(this, :basicColorFactory), :ORANGE)])
                JR.call(this, :jm_clearTarget, [])
                throw({:jreturn, nil})
            end
            if (JR.get(this, :currentTargetLayerInterfaceP) == JR.call(JR.get(this, :waypointPathRunnable), :jm_getTargetLayer, [])) do
                JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_setTargetPathIgnoreNewPath, [JR.get(this, :associatedAdvancedRTSGameLayer), this])
                JR.call(this, :jm_insertWaypoint, [0, JR.get(this, :currentTargetLayerInterfaceP)])
                JR.call(this, :jm_setRandomGeographicMapCellHistory, [JR.get(this, :waypointPathsListP)])
            end
        end
    end)
  end


  def jm_setGeographicMapCellHistoryPath(this, p_geographicMapCellPositionBasicArrayList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPositionBasicArrayList, p_geographicMapCellPositionBasicArrayList)
        JR.call(this, :jm_setCurrentPathGeographicMapCellPosition, [SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()])
        JR.put(this, :nextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        JR.scall(UnitWaypointBehavior, :jm_setGeographicMapCellHistoryPath, [this, JR.lget(f, :geographicMapCellPositionBasicArrayList)])
    end)
  end


  def jm_processWaypoint(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :size, JR.call(JR.get(this, :targetList), :jm_size, []))
        if (JR.lget(f, :size) > 0) do
            JR.lset(f, :targetLayer, JR.call(JR.get(this, :targetList), :jm_get, [0]))
            JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_processWaypoint, [JR.get(this, :associatedAdvancedRTSGameLayer), this, JR.lget(f, :targetLayer), JR.lget(f, :size)])
            if JR.call(JR.lget(f, :targetLayer), :jm_isDestroyed, []) do
                JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings), :WAYPOINT_DESTROYED_SHORT), JR.get(JR.get(this, :basicColorFactory), :YELLOW)])
                JR.call(this, :jm_removeWaypoint, [JR.lget(f, :targetLayer), JR.get(JR.get(this, :unitWaypointStrings), :WAYPOINT_DESTROYED)])
            else
                JR.lset(f, :geographicMapCellPosition, JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCurrentGeographicMapCellPosition, []))
                if JR.call(this, :jm_isTrackingWaypoint, []) do
                    JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_processWaypointTracked, [JR.get(this, :associatedAdvancedRTSGameLayer), this])
                    if JR.call(this, :jm_visitIfAtMidPoint, [JR.lget(f, :geographicMapCellPosition)]) do
                        JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_processWaypointTrackedVisit, [JR.get(this, :associatedAdvancedRTSGameLayer), JR.lget(f, :geographicMapCellPosition)])
                    end
                    if (JR.call(JR.get(this, :currentGeographicMapCellHistoryP), :jm_isAllVisited2, []) && (JR.get(this, :currentTargetLayerInterfaceP) != CollidableDestroyableDamageableLayer.jm_getNullInstance())) do
                        JR.lset(f, :oldWaypointLayer, JR.get(this, :currentTargetLayerInterfaceP))
                        JR.call(JR.call(JR.call(JR.lget(f, :oldWaypointLayer), :jm_getWaypointBehavior, []), :jm_getWaypoint, []), :jm_visit, [JR.get(this, :associatedAdvancedRTSGameLayer)])
                        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings), :ALL_VISITED_SHORT), JR.get(JR.get(this, :basicColorFactory), :GREEN)])
                        JR.call(this, :jm_removeWaypoint, [JR.get(this, :currentTargetLayerInterfaceP), JR.get(JR.get(this, :unitWaypointStrings), :ALL_VISITED)])
                    end
                else
                    if ((JR.get(this, :currentTargetLayerInterfaceP) == nil) || JR.get(this, :waypointOverridesAttacking)) do
                    JR.lset(f, :list, JR.call(JR.call(JR.call(JR.lget(f, :targetLayer), :jm_getWaypointBehavior, []), :jm_getWaypoint, []), :jm_getPathsListFromCacheOnly, [JR.lget(f, :geographicMapCellPosition)]))
                    JR.call(this, :jm_setWaypointPathsList, [JR.lget(f, :list)])
                    if (JR.get(this, :waypointPathsListP) == nil) do
                        JR.put(this, :waitingOnWaypointPath, true)
                        JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings), :THINKING), JR.get(JR.get(this, :basicColorFactory), :GREEN)])
                        JR.call(this, :jm_runWaypointPathTask, [JR.lget(f, :targetLayer)])
                        throw({:jreturn, nil})
                    end
                    JR.call(this, :jm_setWaypointPath, [JR.lget(f, :targetLayer)])
                end
                end
            end
        end
    end)
  end


  def jm_wander(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if JR.call(JR.get(this, :currentGeographicMapCellHistoryP), :jm_isAllVisited2, []) do
            JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_wander, [JR.get(this, :associatedAdvancedRTSGameLayer)])
            JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings), :WANDERING), JR.get(JR.get(this, :basicColorFactory), :RED)])
            JR.call(JR.get(this, :wanderPathsList), :jm_clear, [])
            JR.call(JR.get(this, :wanderPathsList), :jm_add, [JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getSurroundingGeographicMapCellPositionList, [])])
            JR.call(this, :jm_setRandomGeographicMapCellHistory, [JR.get(this, :wanderPathsList)])
        end
        JR.call(this, :jm_visitIfAtMidPoint, [JR.call(this, :jm_getCurrentPathGeographicMapCellPosition, [])])
        JR.call(this, :jm_updateCurrentPathGeographicMapCellPosition, [])
        JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_trackTo, [JR.get(JR.get(this, :unitWaypointStrings), :NEXT_PATH_NODE)])
    end)
  end


  def jm_visitIfAtMidPoint(this, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.lset(f, :unitLayer, JR.get(this, :associatedAdvancedRTSGameLayer))
        if ((JR.lget(f, :geographicMapCellPosition) != SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && (JR.get(this, :nextUnvisitedPathGeographicMapCellPosition) == JR.lget(f, :geographicMapCellPosition))) do
            JR.lset(f, :point, JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getMidPoint, []))
            JR.lset(f, :afterNextPoint, JR.call(JR.get(this, :afterNextUnvisitedPathGeographicMapCellPosition), :jm_getMidPoint, []))
            JR.lset(f, :beyondMidPoint, true)
            if (JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getColumn, []) == JR.call(JR.get(this, :afterNextUnvisitedPathGeographicMapCellPosition), :jm_getColumn, [])) do
                nil
            else
                if (JR.call(JR.lget(f, :point), :jm_getX, []) < JR.call(JR.lget(f, :afterNextPoint), :jm_getX, [])) do
                if (JR.add(JR.call(JR.lget(f, :unitLayer), :jm_getXP, []), JR.call(JR.lget(f, :unitLayer), :jm_getHalfWidth, [])) < JR.call(JR.lget(f, :point), :jm_getX, [])) do
                    JR.lset(f, :beyondMidPoint, false)
                end
            else
                if (JR.add(JR.call(JR.lget(f, :unitLayer), :jm_getXP, []), JR.call(JR.lget(f, :unitLayer), :jm_getHalfWidth, [])) > JR.call(JR.lget(f, :point), :jm_getX, [])) do
                    JR.lset(f, :beyondMidPoint, false)
                end
            end
            end
            if (JR.call(JR.lget(f, :geographicMapCellPosition), :jm_getRow, []) == JR.call(JR.get(this, :afterNextUnvisitedPathGeographicMapCellPosition), :jm_getRow, [])) do
                nil
            else
                if (JR.call(JR.lget(f, :point), :jm_getY, []) < JR.call(JR.lget(f, :afterNextPoint), :jm_getY, [])) do
                if (JR.add(JR.call(JR.lget(f, :unitLayer), :jm_getYP, []), JR.call(JR.lget(f, :unitLayer), :jm_getHalfHeight, [])) < JR.call(JR.lget(f, :point), :jm_getY, [])) do
                    JR.lset(f, :beyondMidPoint, false)
                end
            else
                if (JR.add(JR.call(JR.lget(f, :unitLayer), :jm_getYP, []), JR.call(JR.lget(f, :unitLayer), :jm_getHalfHeight, [])) > JR.call(JR.lget(f, :point), :jm_getY, [])) do
                    JR.lset(f, :beyondMidPoint, false)
                end
            end
            end
            if JR.lget(f, :beyondMidPoint) do
                throw({:jreturn, JR.call(JR.get(this, :currentGeographicMapCellHistoryP), :jm_visit, [JR.lget(f, :geographicMapCellPosition)])})
            end
        end
        throw({:jreturn, false})
    end)
  end


  def jm_processTargetList(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(this, :targetWithoutCachedPathLayerInterface, CollidableDestroyableDamageableLayer.jm_getNullInstance())
        JR.lset(f, :index, JR.int32(JR.call(JR.call(this, :jm_getPossibleTargetList, []), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :layerInterface, JR.call(JR.call(this, :jm_getPossibleTargetList, []), :jm_get, [JR.lget(f, :index)]))
            if JR.call(JR.lget(f, :layerInterface), :jm_isDestroyed, []) do
                JR.call(JR.call(this, :jm_getPossibleTargetList, []), :jm_remove, [JR.lget(f, :layerInterface)])
            else
                JR.call(this, :jm_onEnemyMovement, [JR.lget(f, :layerInterface)])
            end
        end)
        if (JR.get(this, :targetWithoutCachedPathLayerInterface) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.put(this, :waitingOnTargetPath, true)
            JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings), :THINKING_ABOUT_TARGET), JR.get(JR.get(this, :basicColorFactory), :GREEN)])
            JR.call(this, :jm_runWaypointPathTask, [JR.get(this, :currentTargetLayerInterfaceP)])
        end
        JR.call(JR.call(this, :jm_getPossibleTargetList, []), :jm_clear, [])
    end)
  end


  def jm_processTargeting(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((JR.get(this, :currentTargetLayerInterfaceP) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) && ((JR.call(this, :jm_isInSensorRange, [JR.get(this, :currentTargetLayerInterfaceP), JR.call(this, :jm_getCurrentTargetDistance, [])]) || JR.call(this, :jm_isTrackingWaypoint, [])))) do
            if JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_isDestroyed, []) do
                JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_targetDestroyed, [JR.get(this, :associatedAdvancedRTSGameLayer)])
                JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings), :KILL), JR.get(JR.get(this, :basicColorFactory), :ORANGE)])
                JR.call(this, :jm_clearTarget, [])
                throw({:jreturn, nil})
            end
            JR.lset(f, :dx, 0)
            JR.lset(f, :dy, 0)
            if JR.call(this, :jm_isTrackingWaypoint, []) do
                JR.call(this, :jm_updateCurrentPathGeographicMapCellPosition, [])
                JR.lset(f, :point, JR.call(JR.get(this, :nextUnvisitedPathGeographicMapCellPosition), :jm_getMidPoint, []))
                JR.lset(f, :dx, (JR.add(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getXP, []), JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getHalfWidth, [])) - JR.call(JR.lget(f, :point), :jm_getX, [])))
                JR.lset(f, :dy, (JR.add(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getYP, []), JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getHalfHeight, [])) - JR.call(JR.lget(f, :point), :jm_getY, [])))
                JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_processTargeting, [JR.get(this, :associatedAdvancedRTSGameLayer), JR.lget(f, :dx), JR.lget(f, :dy)])
            else
                JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_processTargetingNonWayPoint, [JR.get(this, :associatedAdvancedRTSGameLayer), JR.lget(f, :dx), JR.lget(f, :dy)])
                JR.lset(f, :dx, ((JR.add(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getXP, []), JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getHalfWidth, []))) - (JR.add(JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_getXP, []), JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_getHalfWidth, [])))))
                JR.lset(f, :dy, ((JR.add(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getYP, []), JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getHalfHeight, []))) - (JR.add(JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_getYP, []), JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_getHalfHeight, [])))))
            end
            JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_trackToDXY, [JR.lget(f, :dx), JR.lget(f, :dy)])
        else
            if JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getParentLayer, []), :jm_isDestroyed, []) do
                JR.call(this, :jm_wander, [])
            else
                if JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :showMoreCaptionStates) do
                    JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings), :STOP), JR.get(JR.get(this, :basicColorFactory), :YELLOW)])
                end
                JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_allStop, [])
            end
        end
    end)
  end


  def jm_updateCurrentPathGeographicMapCellPosition(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(this, :jm_setLastPathGeographicMapCellPosition, [JR.call(this, :jm_getCurrentPathGeographicMapCellPosition, [])])
        JR.call(this, :jm_setCurrentPathGeographicMapCellPosition, [JR.get(this, :nextUnvisitedPathGeographicMapCellPosition)])
        JR.put(this, :nextUnvisitedPathGeographicMapCellPosition, JR.call(JR.get(this, :currentGeographicMapCellHistoryP), :jm_getFirstUnvisited, []))
        JR.put(this, :afterNextUnvisitedPathGeographicMapCellPosition, JR.call(JR.get(this, :currentGeographicMapCellHistoryP), :jm_getAfterIfNotLast, [JR.get(this, :nextUnvisitedPathGeographicMapCellPosition)]))
        if (JR.call(this, :jm_getCurrentPathGeographicMapCellPosition, []) != JR.get(this, :nextUnvisitedPathGeographicMapCellPosition)) do
            JR.call(JR.get(this, :progressTimeDelayHelper), :jm_setStartTimeTNT, [])
        end
    end)
  end


  def jm_setWaypointPath(this, p_waypointLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :waypointLayer, p_waypointLayer)
        if (JR.call(JR.get(this, :waypointPathsListP), :jm_size, []) != 0) do
            JR.call(this, :jm_setCurrentTargetLayerInterface, [JR.lget(f, :waypointLayer)])
            JR.lset(f, :MAX, J.Integer.jstatic_MAX_VALUE())
            JR.call(this, :jm_setCurrentTargetDistance, [JR.lget(f, :MAX)])
            JR.call(this, :jm_setRandomGeographicMapCellHistory, [JR.get(this, :waypointPathsListP)])
        else
            JR.call(JR.call(JR.call(JR.lget(f, :waypointLayer), :jm_getWaypointBehavior, []), :jm_getWaypoint, []), :jm_visit, [JR.get(this, :associatedAdvancedRTSGameLayer)])
            JR.call(JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getCaptionAnimationHelper, []), :jm_update, [JR.get(JR.get(this, :unitWaypointStrings), :ALREADY_THERE_SHORT), JR.get(JR.get(this, :basicColorFactory), :YELLOW)])
            JR.call(this, :jm_removeWaypoint, [JR.lget(f, :waypointLayer), JR.get(JR.get(this, :unitWaypointStrings), :ALREADY_THERE)])
        end
    end)
  end


  def jm_runWaypointPathTask(this, p_waypointLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :waypointLayer, p_waypointLayer)
        JR.call(this, :jm_setWaypointPathsList, [UnitWaypointBehavior2.jstatic_runningWaypointPathList()])
        if JR.call(JR.get(this, :waypointPathRunnable), :jm_isRunning, []) do
            throw({:jexception, JR.exception("Exception", "Should never be running here")})
        end
        JR.call(JR.get(this, :waypointPathRunnable), :jm_setRunning, [true])
        JR.call(JR.get(this, :waypointPathRunnable), :jm_setUnitLayer, [JR.get(this, :associatedAdvancedRTSGameLayer)])
        JR.call(JR.get(this, :waypointPathRunnable), :jm_setTargetLayer, [JR.lget(f, :waypointLayer)])
        JR.call(JR.get(this, :pathFindingThreadPool), :jm_runTask, [JR.get(this, :waypointPathRunnable)])
    end)
  end


  def jm_removeWaypoint(this, p_waypointLayer, p_reason) when (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :waypointLayer, p_waypointLayer)
      JR.lset(f, :reason, p_reason)
        JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_removeWaypoint, [JR.get(this, :associatedAdvancedRTSGameLayer), this, JR.lget(f, :waypointLayer), JR.lget(f, :reason)])
        JR.call(JR.get(this, :targetList), :jm_remove, [JR.lget(f, :waypointLayer)])
        JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_removeWaypointList, [JR.get(this, :associatedAdvancedRTSGameLayer), this, JR.get(this, :targetList)])
        if (JR.get(this, :currentTargetLayerInterfaceP) == JR.lget(f, :waypointLayer)) do
            JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_removeWaypointClear, [JR.get(this, :associatedAdvancedRTSGameLayer)])
            JR.call(this, :jm_clearTarget, [])
        end
    end)
  end

  def jm_removeWaypoint(this, a1, a2), do: JR.scall(UnitWaypointBehavior, :jm_removeWaypoint, [this, a1, a2])


  def jm_clearTarget(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_clearTarget, [JR.get(this, :associatedAdvancedRTSGameLayer)])
        JR.call(this, :jm_setCurrentTargetLayerInterface, [CollidableDestroyableDamageableLayer.jm_getNullInstance()])
        JR.call(this, :jm_setTrackingWaypoint, [false])
        JR.lset(f, :MAX, J.Integer.jstatic_MAX_VALUE())
        JR.call(this, :jm_setCurrentTargetDistance, [JR.lget(f, :MAX)])
        JR.call(TrackingEventHandler.jm_getInstance(), :jm_fireEvent, [JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_getTrackingEvent, [])])
    end)
  end


  def jm_isWaypointListEmptyOrOnlyTargets(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :list, JR.get(this, :targetList))
        if (JR.call(JR.lget(f, :list), :jm_size, []) == 0) do
            throw({:jreturn, true})
        end
        JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :list), :jm_size, []) - 1))
        JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
            JR.lset(f, :layerInterface, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
            if JR.call(JR.lget(f, :layerInterface), :jm_isWaypointListEmptyOrOnlyTargets, []) do
                throw({:jreturn, false})
            end
        end)
        throw({:jreturn, true})
    end)
  end


  def jm_isCloseRange(this, p_layerInterface, p_targetDistance) when is_integer(p_targetDistance) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :targetDistance, p_targetDistance)
        throw({:jreturn, (JR.lget(f, :targetDistance) < JR.add(JR.get(this, :closeRange), JR.call(JR.lget(f, :layerInterface), :jm_getHalfHeight, [])))})
    end)
  end

  def jm_isCloseRange(this, a1, a2), do: JR.scall(UnitWaypointBehavior, :jm_isCloseRange, [this, a1, a2])


  def jm_isInSensorRange(this, p_layerInterface, p_targetDistance) when is_integer(p_targetDistance) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :targetDistance, p_targetDistance)
        throw({:jreturn, (JR.lget(f, :targetDistance) < JR.add(JR.get(this, :sensorRange), JR.call(JR.lget(f, :layerInterface), :jm_getHalfHeight, [])))})
    end)
  end

  def jm_isInSensorRange(this, a1, a2), do: JR.scall(UnitWaypointBehavior, :jm_isInSensorRange, [this, a1, a2])


  def jm_getCurrentTargetingStateString(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        if (JR.get(this, :currentTargetLayerInterfaceP) != CollidableDestroyableDamageableLayer.jm_getNullInstance()) do
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [UnitWaypointBehavior2.jstatic_TARGET_LAYER()])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.get(this, :currentTargetLayerInterfaceP), :jm_getName, [])])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [" with "])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [UnitWaypointBehavior2.jstatic_TARGET_DISTANCE()])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.int32(JR.call(this, :jm_getCurrentTargetDistance, []))])
        end
        throw({:jreturn, JR.call(JR.lget(f, :stringBuffer), :jm_toString, [])})
    end)
  end


  def jm_addWaypointFromUser(this, p_advancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :advancedRTSGameLayer, p_advancedRTSGameLayer)
        if JR.call(JR.lget(f, :advancedRTSGameLayer), :jm_isDestroyed, []) do
            throw({:jexception, JR.exception("Exception", "Trying to add a dead: " <> JR.str(JR.lget(f, :advancedRTSGameLayer)))})
        end
        JR.call(JR.get(JR.get(this, :associatedAdvancedRTSGameLayer), :waypoint2LogHelperP), :jm_addWaypointFromUser, [JR.get(this, :associatedAdvancedRTSGameLayer), JR.lget(f, :advancedRTSGameLayer)])
        JR.call(JR.get(this, :targetList), :jm_clear, [])
        JR.call(JR.get(this, :targetList), :jm_add, [JR.lget(f, :advancedRTSGameLayer)])
        JR.call(this, :jm_clearTarget, [])
    end)
  end


  def jm_addBuildingChase(this, p_allbinaryLayer, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allbinaryLayer, p_allbinaryLayer)
      JR.lset(f, :cellPosition, p_cellPosition)
        if !JR.call(JR.call(JR.get(this, :buildingSteeringVisitor), :jm_getList, []), :jm_contains, [JR.lget(f, :allbinaryLayer)]) do
            JR.call(JR.call(JR.get(this, :buildingSteeringVisitor), :jm_getList, []), :jm_add, [JR.lget(f, :allbinaryLayer)])
            JR.call(JR.call(JR.get(this, :buildingSteeringVisitor), :jm_getPositionList, []), :jm_add, [JR.lget(f, :cellPosition)])
        end
        if !JR.call(JR.call(this, :jm_getSteeringVisitorList, []), :jm_contains, [JR.get(this, :buildingSteeringVisitor)]) do
            JR.call(JR.call(this, :jm_getSteeringVisitorList, []), :jm_add, [JR.get(this, :buildingSteeringVisitor)])
        end
    end)
  end


  def jm_buildingChase(this, p_allbinaryLayer, p_cellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :allbinaryLayer, p_allbinaryLayer)
      JR.lset(f, :cellPosition, p_cellPosition)
        throw({:jreturn, JR.call(JR.get(this, :associatedAdvancedRTSGameLayer), :jm_buildingChase, [JR.lget(f, :allbinaryLayer), JR.lget(f, :cellPosition)])})
    end)
  end
end


