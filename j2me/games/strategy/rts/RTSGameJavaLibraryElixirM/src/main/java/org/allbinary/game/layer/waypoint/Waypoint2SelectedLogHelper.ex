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

  def jrc(), do: 1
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

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> nil end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instanceC, fn -> jstatic_set_instanceC(Waypoint2SelectedLogHelper.jnew()) end)
    end)
    nil
  end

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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :positionStrings, PositionStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :ENEMY_POSSIBLE_TARGET, " Enemy Possible Target: ")
        JR.rput(this, :CLOSE_RANGE, "closeRange: ")
        JR.rput(this, :SENSOR_RANGE, " sensorRange: ")
        JR.rput(this, :ONLY_TARGETS, " Only Targets: ")
        JR.rput(this, :SHORTER_THAN_CURRENT_TARGET_DISTANCE, " isShorterThanCurrentTargetDistance: ")
        JR.rput(this, :CURRENT_TARGET_DESTROYED, " isCurrentTargetDestroyed: ")
        JR.rput(this, :CURRENT_TARGET_NOT_AVAILABLE, " isCurrentTargetNotAvailable: ")
        JR.rput(this, :PROCESS_POSSIBLE_TARGET, "selected: processPossibleTarget1")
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
    JR.class_init(__MODULE__)
    Waypoint2SelectedLogHelper.jstatic_instanceC()
  end


  def jm_initRange(this, p_associatedAdvancedRTSGameLayer, p_closeRange, p_sensorRange) when is_integer(p_closeRange) and is_integer(p_sensorRange) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :CLOSE_RANGE)])
        JR.call(l_stringBuffer, :jm_appendint, [p_closeRange])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :SENSOR_RANGE)])
        JR.call(l_stringBuffer, :jm_appendint, [p_sensorRange])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "selected: initRange"])
    end)
  end

  def jm_initRange(this, a1, a2, a3), do: JR.scall(Waypoint2LogHelper, :jm_initRange, [this, a1, a2, a3])


  def jm_processPossibleTarget(this, p_associatedAdvancedRTSGameLayer, p_waypointBehaviorBase, p_layerInterface, p_anotherTargetDistance, p_isShorterThanCurrentTargetDistance, p_isCurrentTargetDestroyed) when is_integer(p_anotherTargetDistance) and is_boolean(p_isShorterThanCurrentTargetDistance) and is_boolean(p_isCurrentTargetDestroyed) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(p_waypointBehaviorBase, :jm_isWaypointListEmptyOrOnlyTargets, []) && JR.call(p_waypointBehaviorBase, :jm_isInSensorRange, [p_layerInterface, p_anotherTargetDistance])) do
            l_stringBuffer = StringMaker.jnew()
            JR.call(l_stringBuffer, :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :ONLY_TARGETS)])
            JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(p_waypointBehaviorBase, :jm_isWaypointListEmptyOrOnlyTargets, [])])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :SHORTER_THAN_CURRENT_TARGET_DISTANCE)])
            JR.call(l_stringBuffer, :jm_appendboolean, [p_isShorterThanCurrentTargetDistance])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :CURRENT_TARGET_DESTROYED)])
            JR.call(l_stringBuffer, :jm_appendboolean, [p_isCurrentTargetDestroyed])
            JR.call(l_stringBuffer, :jm_append, [JR.get(this, :CURRENT_TARGET_NOT_AVAILABLE)])
            JR.call(l_stringBuffer, :jm_appendboolean, [((JR.call(p_waypointBehaviorBase, :jm_getCurrentTargetLayerInterface, []) == nil))])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, JR.get(this, :PROCESS_POSSIBLE_TARGET)])
        end
    end)
  end

  def jm_processPossibleTarget(this, a1, a2, a3, a4, a5, a6), do: JR.scall(Waypoint2LogHelper, :jm_processPossibleTarget, [this, a1, a2, a3, a4, a5, a6])


  def jm_processSetTarget(this, p_associatedAdvancedRTSGameLayer, p_waypointBehaviorBase, p_layerInterface, p_anotherTargetDistance) when is_integer(p_anotherTargetDistance) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_waypointBehaviorBase, :jm_getCurrentTargetingStateString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :ENEMY_POSSIBLE_TARGET)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_layerInterface, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" anotherTargetDistance: "])
        JR.call(l_stringBuffer, :jm_appendint, [p_anotherTargetDistance])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "selected: processPossibleTarget2"])
    end)
  end

  def jm_processSetTarget(this, a1, a2, a3, a4), do: JR.scall(Waypoint2LogHelper, :jm_processSetTarget, [this, a1, a2, a3, a4])


  def jm_processPossibleTargetCloser(this, p_associatedAdvancedRTSGameLayer, p_waypointBehaviorBase, p_layerInterface, p_anotherTargetDistance) when is_integer(p_anotherTargetDistance) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_waypointBehaviorBase, :jm_getCurrentTargetingStateString, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(this, :ENEMY_POSSIBLE_TARGET)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_layerInterface, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" anotherTargetDistance: "])
        JR.call(l_stringBuffer, :jm_appendint, [p_anotherTargetDistance])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "selected: processPossibleTarget3"])
    end)
  end

  def jm_processPossibleTargetCloser(this, a1, a2, a3, a4), do: JR.scall(Waypoint2LogHelper, :jm_processPossibleTargetCloser, [this, a1, a2, a3, a4])


  def jm_setTarget(this, p_associatedAdvancedRTSGameLayer, p_waypointBehaviorBase, p_layerInterface, p_anotherTargetDistance) when is_integer(p_anotherTargetDistance) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_waypointBehaviorBase, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" targeting: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_layerInterface, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" at: "])
        JR.call(l_stringBuffer, :jm_appendint, [p_anotherTargetDistance])
        JR.call(l_stringBuffer, :jm_append, [" instead of: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_waypointBehaviorBase, :jm_getCurrentTargetingStateString, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "selected: setTarget"])
    end)
  end

  def jm_setTarget(this, a1, a2, a3, a4), do: JR.scall(Waypoint2LogHelper, :jm_setTarget, [this, a1, a2, a3, a4])


  def jm_setTargetPath(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, ["Target Destroyed", this, "selected: setTargetPath"])
    end)
  end


  def jm_setTargetPathIgnoreNewPath(this, p_associatedAdvancedRTSGameLayer, p_waypointBehaviorBase) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" Set Path To Target: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(p_waypointBehaviorBase, :jm_getCurrentTargetLayerInterface, []), :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.call(p_waypointBehaviorBase, :jm_getCurrentTargetLayerInterface, [])])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "selected: setTargetPath"])
    end)
  end


  def jm_processWaypoint(this, p_associatedAdvancedRTSGameLayer, p_waypointBehaviorBase, p_targetLayer, p_size) when is_integer(p_size) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" Size: "])
        JR.call(l_stringBuffer, :jm_appendint, [p_size])
        JR.call(l_stringBuffer, :jm_append, [" Waypoint: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_targetLayer, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" Target: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.call(p_waypointBehaviorBase, :jm_getCurrentTargetLayerInterface, [])])])
        JR.call(l_stringBuffer, :jm_append, [" isTrackingWaypoint: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(p_waypointBehaviorBase, :jm_isTrackingWaypoint, [])])
        JR.call(l_stringBuffer, :jm_append, [" WaypointOverridesAttacking: "])
        JR.call(l_stringBuffer, :jm_appendboolean, [JR.call(p_waypointBehaviorBase, :jm_isWaypointOverridesAttacking, [])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "selected: processWaypoint"])
    end)
  end

  def jm_processWaypoint(this, a1, a2, a3, a4), do: JR.scall(Waypoint2LogHelper, :jm_processWaypoint, [this, a1, a2, a3, a4])


  def jm_processWaypointTracked(this, p_associatedAdvancedRTSGameLayer, p_waypointBehaviorBase) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" currentPathGeographicMapCellPosition: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.call(p_waypointBehaviorBase, :jm_getCurrentPathGeographicMapCellPosition, [])])])
        JR.call(l_stringBuffer, :jm_append, [" nextUnvisitedPathGeographicMapCellPosition: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.call(p_waypointBehaviorBase, :jm_getNextUnvisitedPathGeographicMapCellPosition, [])])])
        JR.call(l_stringBuffer, :jm_append, [" Tracked: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.call(JR.call(p_waypointBehaviorBase, :jm_getCurrentGeographicMapCellHistory, []), :jm_getTracked, [])])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "selected: processWaypoint"])
    end)
  end


  def jm_processWaypointTrackedVisit(this, p_associatedAdvancedRTSGameLayer, p_geographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" Visited: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [p_geographicMapCellPosition])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "selected: processWaypoint"])
    end)
  end


  def jm_processWaypointTrackedWithoutProgress(this, p_associatedAdvancedRTSGameLayer, p_reason) when (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])]), :jm_append, [p_reason]), :jm_toString, []), this, "turnTo"])
    end)
  end

  def jm_processWaypointTrackedWithoutProgress(this, a1, a2), do: JR.scall(Waypoint2LogHelper, :jm_processWaypointTrackedWithoutProgress, [this, a1, a2])


  def jm_wander(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, []), this, "wander"])
    end)
  end


  def jm_targetDestroyed(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])]), :jm_append, [" Target Destroyed"]), :jm_toString, []), this, "selected: processTargeting"])
    end)
  end


  def jm_processTargeting(this, p_associatedAdvancedRTSGameLayer, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :positionStrings), :DX_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [p_dx])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :positionStrings), :DY_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [p_dy])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "selected: processTargeting"])
    end)
  end

  def jm_processTargeting(this, a1, a2, a3), do: JR.scall(Waypoint2LogHelper, :jm_processTargeting, [this, a1, a2, a3])


  def jm_processTargetingNonWayPoint(this, p_associatedAdvancedRTSGameLayer, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" Targeting Non Waypoint "])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :positionStrings), :DX_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [p_dx])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :positionStrings), :DY_LABEL)])
        JR.call(l_stringBuffer, :jm_appendint, [p_dy])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "selected: processTargeting"])
    end)
  end

  def jm_processTargetingNonWayPoint(this, a1, a2, a3), do: JR.scall(Waypoint2LogHelper, :jm_processTargetingNonWayPoint, [this, a1, a2, a3])


  def jm_removeWaypoint(this, p_associatedAdvancedRTSGameLayer, p_unitWaypointBehavior2, p_waypointLayer, p_reason) when (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_unitWaypointBehavior2, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" remove: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_waypointLayer, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" because: "])
        JR.call(l_stringBuffer, :jm_append, [p_reason])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "selected: removeWaypoint"])
    end)
  end

  def jm_removeWaypoint(this, a1, a2, a3, a4), do: JR.scall(Waypoint2LogHelper, :jm_removeWaypoint, [this, a1, a2, a3, a4])


  def jm_removeWaypointList(this, p_associatedAdvancedRTSGameLayer, p_unitWaypointBehavior2, p_list) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_unitWaypointBehavior2, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" Waypoints: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [p_list])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "selected: removeWaypoint"])
    end)
  end


  def jm_removeWaypointClear(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])]), :jm_append, [" Clearing removed waypoint"]), :jm_toString, []), this, "selected: removeWaypoint"])
    end)
  end


  def jm_clearTarget(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])]), :jm_append, [" Cleared Target"]), :jm_toString, []), this, "selected: clearTarget"])
    end)
  end


  def jm_addWaypointFromUser(this, p_associatedAdvancedRTSGameLayer, p_advancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])])
        JR.call(l_stringBuffer, :jm_append, [" Adding Waypoint to Selected: "])
        JR.call(l_stringBuffer, :jm_append, [JR.call(p_advancedRTSGameLayer, :jm_getName, [])])
        if (JR.call(p_advancedRTSGameLayer, :jm_getParentLayer, []) != nil) do
            JR.call(l_stringBuffer, :jm_append, [" With Parent: "])
            JR.call(l_stringBuffer, :jm_append, [JR.call(JR.call(p_advancedRTSGameLayer, :jm_getParentLayer, []), :jm_getName, [])])
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(l_stringBuffer, :jm_toString, []), this, "selected: onWaypointEvent"])
    end)
  end


  def jm_targetMovedSoRetarget(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(p_associatedAdvancedRTSGameLayer, :jm_getName, [])]), :jm_append, [" - target moved so retargeting"]), :jm_toString, []), this, "turnTo"])
    end)
  end
end


