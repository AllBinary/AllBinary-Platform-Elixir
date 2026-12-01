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

defmodule Waypoint2SelectedLogHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: Waypoint2LogHelper
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTargetPath), do: PathFindingLayerInterface
  def jparam_type(:jm_wander), do: PathFindingLayerInterface
  def jparam_type(:jm_targetDestroyed), do: PathFindingLayerInterface
  def jparam_type(:jm_removeWaypointClear), do: PathFindingLayerInterface
  def jparam_type(:jm_clearTarget), do: PathFindingLayerInterface
  def jparam_type(:jm_targetMovedSoRetarget), do: PathFindingLayerInterface
  def jparam_type(_), do: nil

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> Waypoint2SelectedLogHelper.jnew() end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :positionStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :ENEMY_POSSIBLE_TARGET, nil)
    JR.put(this, :CLOSE_RANGE, nil)
    JR.put(this, :SENSOR_RANGE, nil)
    JR.put(this, :ONLY_TARGETS, nil)
    JR.put(this, :SHORTER_THAN_CURRENT_TARGET_DISTANCE, nil)
    JR.put(this, :CURRENT_TARGET_DESTROYED, nil)
    JR.put(this, :CURRENT_TARGET_NOT_AVAILABLE, nil)
    JR.put(this, :PROCESS_POSSIBLE_TARGET, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.put(this, :positionStrings, PositionStrings.jm_getInstance())
        JR.put(this, :stringUtil, StringUtil.jm_getInstance())
        JR.put(this, :ENEMY_POSSIBLE_TARGET, " Enemy Possible Target: ")
        JR.put(this, :CLOSE_RANGE, "closeRange: ")
        JR.put(this, :SENSOR_RANGE, " sensorRange: ")
        JR.put(this, :ONLY_TARGETS, " Only Targets: ")
        JR.put(this, :SHORTER_THAN_CURRENT_TARGET_DISTANCE, " isShorterThanCurrentTargetDistance: ")
        JR.put(this, :CURRENT_TARGET_DESTROYED, " isCurrentTargetDestroyed: ")
        JR.put(this, :CURRENT_TARGET_NOT_AVAILABLE, " isCurrentTargetNotAvailable: ")
        JR.put(this, :PROCESS_POSSIBLE_TARGET, "selected: processPossibleTarget1")
    nil
  end

  def jinit(this) do
    Waypoint2LogHelper.jinit(this)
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
        throw({:jreturn, Waypoint2SelectedLogHelper.jstatic_instanceC()})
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
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :CLOSE_RANGE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :closeRange)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :SENSOR_RANGE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :sensorRange)])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: initRange"])
    end)
  end

  def jm_initRange(this, a1, a2, a3), do: JR.scall(Waypoint2LogHelper, :jm_initRange, [this, a1, a2, a3])


  def jm_processPossibleTarget(this, p_associatedAdvancedRTSGameLayer, p_waypointBehaviorBase, p_layerInterface, p_anotherTargetDistance, p_isShorterThanCurrentTargetDistance, p_isCurrentTargetDestroyed) when is_integer(p_anotherTargetDistance) and is_boolean(p_isShorterThanCurrentTargetDistance) and is_boolean(p_isCurrentTargetDestroyed) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :waypointBehaviorBase, p_waypointBehaviorBase)
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :anotherTargetDistance, p_anotherTargetDistance)
      JR.lset(f, :isShorterThanCurrentTargetDistance, p_isShorterThanCurrentTargetDistance)
      JR.lset(f, :isCurrentTargetDestroyed, p_isCurrentTargetDestroyed)
        if (JR.call(JR.lget(f, :waypointBehaviorBase), :jm_isWaypointListEmptyOrOnlyTargets, []) && JR.call(JR.lget(f, :waypointBehaviorBase), :jm_isInSensorRange, [JR.lget(f, :layerInterface), JR.lget(f, :anotherTargetDistance)])) do
            JR.lset(f, :stringBuffer, StringMaker.jnew())
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :ONLY_TARGETS)])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendboolean, [JR.call(JR.lget(f, :waypointBehaviorBase), :jm_isWaypointListEmptyOrOnlyTargets, [])])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :SHORTER_THAN_CURRENT_TARGET_DISTANCE)])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendboolean, [JR.lget(f, :isShorterThanCurrentTargetDistance)])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :CURRENT_TARGET_DESTROYED)])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendboolean, [JR.lget(f, :isCurrentTargetDestroyed)])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :CURRENT_TARGET_NOT_AVAILABLE)])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendboolean, [((JR.call(JR.lget(f, :waypointBehaviorBase), :jm_getCurrentTargetLayerInterface, []) == nil))])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(this, :PROCESS_POSSIBLE_TARGET)])
        end
    end)
  end

  def jm_processPossibleTarget(this, a1, a2, a3, a4, a5, a6), do: JR.scall(Waypoint2LogHelper, :jm_processPossibleTarget, [this, a1, a2, a3, a4, a5, a6])


  def jm_processSetTarget(this, p_associatedAdvancedRTSGameLayer, p_waypointBehaviorBase, p_layerInterface, p_anotherTargetDistance) when is_integer(p_anotherTargetDistance) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :waypointBehaviorBase, p_waypointBehaviorBase)
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :anotherTargetDistance, p_anotherTargetDistance)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :waypointBehaviorBase), :jm_getCurrentTargetingStateString, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :ENEMY_POSSIBLE_TARGET)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :layerInterface), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" anotherTargetDistance: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :anotherTargetDistance)])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: processPossibleTarget2"])
    end)
  end

  def jm_processSetTarget(this, a1, a2, a3, a4), do: JR.scall(Waypoint2LogHelper, :jm_processSetTarget, [this, a1, a2, a3, a4])


  def jm_processPossibleTargetCloser(this, p_associatedAdvancedRTSGameLayer, p_waypointBehaviorBase, p_layerInterface, p_anotherTargetDistance) when is_integer(p_anotherTargetDistance) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :waypointBehaviorBase, p_waypointBehaviorBase)
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :anotherTargetDistance, p_anotherTargetDistance)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :waypointBehaviorBase), :jm_getCurrentTargetingStateString, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(this, :ENEMY_POSSIBLE_TARGET)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :layerInterface), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" anotherTargetDistance: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :anotherTargetDistance)])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: processPossibleTarget3"])
    end)
  end

  def jm_processPossibleTargetCloser(this, a1, a2, a3, a4), do: JR.scall(Waypoint2LogHelper, :jm_processPossibleTargetCloser, [this, a1, a2, a3, a4])


  def jm_setTarget(this, p_associatedAdvancedRTSGameLayer, p_waypointBehaviorBase, p_layerInterface, p_anotherTargetDistance) when is_integer(p_anotherTargetDistance) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :waypointBehaviorBase, p_waypointBehaviorBase)
      JR.lset(f, :layerInterface, p_layerInterface)
      JR.lset(f, :anotherTargetDistance, p_anotherTargetDistance)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :waypointBehaviorBase), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" targeting: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :layerInterface), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" at: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :anotherTargetDistance)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" instead of: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :waypointBehaviorBase), :jm_getCurrentTargetingStateString, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: setTarget"])
    end)
  end

  def jm_setTarget(this, a1, a2, a3, a4), do: JR.scall(Waypoint2LogHelper, :jm_setTarget, [this, a1, a2, a3, a4])


  def jm_setTargetPath(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Target Destroyed", this, "selected: setTargetPath"])
    end)
  end


  def jm_setTargetPathIgnoreNewPath(this, p_associatedAdvancedRTSGameLayer, p_waypointBehaviorBase) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :waypointBehaviorBase, p_waypointBehaviorBase)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Set Path To Target: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.call(JR.lget(f, :waypointBehaviorBase), :jm_getCurrentTargetLayerInterface, []), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.call(JR.lget(f, :waypointBehaviorBase), :jm_getCurrentTargetLayerInterface, [])])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: setTargetPath"])
    end)
  end


  def jm_processWaypoint(this, p_associatedAdvancedRTSGameLayer, p_waypointBehaviorBase, p_targetLayer, p_size) when is_integer(p_size) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :waypointBehaviorBase, p_waypointBehaviorBase)
      JR.lset(f, :targetLayer, p_targetLayer)
      JR.lset(f, :size, p_size)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Size: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :size)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Waypoint: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :targetLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Target: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.call(JR.lget(f, :waypointBehaviorBase), :jm_getCurrentTargetLayerInterface, [])])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" isTrackingWaypoint: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendboolean, [JR.call(JR.lget(f, :waypointBehaviorBase), :jm_isTrackingWaypoint, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" WaypointOverridesAttacking: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendboolean, [JR.call(JR.lget(f, :waypointBehaviorBase), :jm_isWaypointOverridesAttacking, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: processWaypoint"])
    end)
  end

  def jm_processWaypoint(this, a1, a2, a3, a4), do: JR.scall(Waypoint2LogHelper, :jm_processWaypoint, [this, a1, a2, a3, a4])


  def jm_processWaypointTracked(this, p_associatedAdvancedRTSGameLayer, p_waypointBehaviorBase) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :waypointBehaviorBase, p_waypointBehaviorBase)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" currentPathGeographicMapCellPosition: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.call(JR.lget(f, :waypointBehaviorBase), :jm_getCurrentPathGeographicMapCellPosition, [])])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" nextUnvisitedPathGeographicMapCellPosition: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.call(JR.lget(f, :waypointBehaviorBase), :jm_getNextUnvisitedPathGeographicMapCellPosition, [])])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Tracked: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.call(JR.call(JR.lget(f, :waypointBehaviorBase), :jm_getCurrentGeographicMapCellHistory, []), :jm_getTracked, [])])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: processWaypoint"])
    end)
  end


  def jm_processWaypointTrackedVisit(this, p_associatedAdvancedRTSGameLayer, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :geographicMapCellPosition, p_geographicMapCellPosition)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Visited: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.lget(f, :geographicMapCellPosition)])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: processWaypoint"])
    end)
  end


  def jm_processWaypointTrackedWithoutProgress(this, p_associatedAdvancedRTSGameLayer, p_reason) when (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :reason, p_reason)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [JR.lget(f, :reason)]), :jm_toString, []), this, "turnTo"])
    end)
  end

  def jm_processWaypointTrackedWithoutProgress(this, a1, a2), do: JR.scall(Waypoint2LogHelper, :jm_processWaypointTrackedWithoutProgress, [this, a1, a2])


  def jm_wander(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, []), this, "wander"])
    end)
  end


  def jm_targetDestroyed(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" Target Destroyed"]), :jm_toString, []), this, "selected: processTargeting"])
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
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :positionStrings), :DX_LABEL)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :dx)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :positionStrings), :DY_LABEL)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :dy)])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: processTargeting"])
    end)
  end

  def jm_processTargeting(this, a1, a2, a3), do: JR.scall(Waypoint2LogHelper, :jm_processTargeting, [this, a1, a2, a3])


  def jm_processTargetingNonWayPoint(this, p_associatedAdvancedRTSGameLayer, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Targeting Non Waypoint "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :positionStrings), :DX_LABEL)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :dx)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :positionStrings), :DY_LABEL)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :dy)])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: processTargeting"])
    end)
  end

  def jm_processTargetingNonWayPoint(this, a1, a2, a3), do: JR.scall(Waypoint2LogHelper, :jm_processTargetingNonWayPoint, [this, a1, a2, a3])


  def jm_removeWaypoint(this, p_associatedAdvancedRTSGameLayer, p_unitWaypointBehavior2, p_waypointLayer, p_reason) when (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :unitWaypointBehavior2, p_unitWaypointBehavior2)
      JR.lset(f, :waypointLayer, p_waypointLayer)
      JR.lset(f, :reason, p_reason)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :unitWaypointBehavior2), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" remove: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :waypointLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" because: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.lget(f, :reason)])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: removeWaypoint"])
    end)
  end

  def jm_removeWaypoint(this, a1, a2, a3, a4), do: JR.scall(Waypoint2LogHelper, :jm_removeWaypoint, [this, a1, a2, a3, a4])


  def jm_removeWaypointList(this, p_associatedAdvancedRTSGameLayer, p_unitWaypointBehavior2, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :unitWaypointBehavior2, p_unitWaypointBehavior2)
      JR.lset(f, :list, p_list)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :unitWaypointBehavior2), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Waypoints: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.lget(f, :list)])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: removeWaypoint"])
    end)
  end


  def jm_removeWaypointClear(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" Clearing removed waypoint"]), :jm_toString, []), this, "selected: removeWaypoint"])
    end)
  end


  def jm_clearTarget(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" Cleared Target"]), :jm_toString, []), this, "selected: clearTarget"])
    end)
  end


  def jm_addWaypointFromUser(this, p_associatedAdvancedRTSGameLayer, p_advancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :advancedRTSGameLayer, p_advancedRTSGameLayer)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Adding Waypoint to Selected: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :advancedRTSGameLayer), :jm_getName, [])])
        if (JR.call(JR.lget(f, :advancedRTSGameLayer), :jm_getParentLayer, []) != nil) do
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [" With Parent: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.call(JR.lget(f, :advancedRTSGameLayer), :jm_getParentLayer, []), :jm_getName, [])])
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: onWaypointEvent"])
    end)
  end


  def jm_targetMovedSoRetarget(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" - target moved so retargeting"]), :jm_toString, []), this, "turnTo"])
    end)
  end
end


