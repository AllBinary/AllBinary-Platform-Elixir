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

defmodule WaypointSelectedLogHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: WaypointLogHelper
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_moveAwayFromBuilding), do: PathFindingLayerInterface
  def jparam_type(:jm_setRandomGeographicMapCellHistory), do: PathFindingLayerInterface
  def jparam_type(_), do: nil

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> WaypointSelectedLogHelper.jnew() end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :stringUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.put(this, :stringUtil, StringUtil.jm_getInstance())
    nil
  end

  def jinit(this) do
    WaypointLogHelper.jinit(this)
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
        throw({:jreturn, WaypointSelectedLogHelper.jstatic_instanceC()})
    end)
  end


  def jm_onWaypointEvent(this, p_associatedAdvancedRTSGameLayer, p_advancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :advancedRTSGameLayer, p_advancedRTSGameLayer)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" onWaypointEvent: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :advancedRTSGameLayer), :jm_getName, [])])
        if (JR.call(JR.lget(f, :advancedRTSGameLayer), :jm_getParentLayer, []) != nil) do
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [" With Parent: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.call(JR.lget(f, :advancedRTSGameLayer), :jm_getParentLayer, []), :jm_getName, [])])
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "onWaypointEvent"])
    end)
  end


  def jm_addWaypointFromBuilding(this, p_associatedAdvancedRTSGameLayer, p_advancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :advancedRTSGameLayer, p_advancedRTSGameLayer)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Adding Waypoint: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :advancedRTSGameLayer), :jm_getName, [])])
        if (JR.call(JR.lget(f, :advancedRTSGameLayer), :jm_getParentLayer, []) != nil) do
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [" With Parent: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.call(JR.lget(f, :advancedRTSGameLayer), :jm_getParentLayer, []), :jm_getName, [])])
        end
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: onWaypointEvent"])
    end)
  end


  def jm_addWaypointFromBuildingList(this, p_associatedAdvancedRTSGameLayer, p_advancedRTSGameLayer, p_list) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :advancedRTSGameLayer, p_advancedRTSGameLayer)
      JR.lset(f, :list, p_list)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Waypoints: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.lget(f, :list)])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: onWaypointEvent"])
    end)
  end


  def jm_insertWaypoint(this, p_associatedAdvancedRTSGameLayer, p_index, p_rtsLayer, p_waypointName) when is_integer(p_index) and (is_binary(p_waypointName) or is_nil(p_waypointName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :index, p_index)
      JR.lset(f, :rtsLayer, p_rtsLayer)
      JR.lset(f, :waypointName, p_waypointName)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.lget(f, :waypointName)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Insert: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :rtsLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" for Waypoint: "])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: insertWaypoint"])
    end)
  end

  def jm_insertWaypoint(this, a1, a2, a3, a4), do: JR.scall(WaypointLogHelper, :jm_insertWaypoint, [this, a1, a2, a3, a4])


  def jm_insertWaypointList(this, p_associatedAdvancedRTSGameLayer, p_index, p_rtsLayer, p_waypointName, p_list) when is_integer(p_index) and (is_binary(p_waypointName) or is_nil(p_waypointName)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :index, p_index)
      JR.lset(f, :rtsLayer, p_rtsLayer)
      JR.lset(f, :waypointName, p_waypointName)
      JR.lset(f, :list, p_list)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.lget(f, :waypointName)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Insert: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :rtsLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Waypoints: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.lget(f, :list)])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: insertWaypoint"])
    end)
  end

  def jm_insertWaypointList(this, a1, a2, a3, a4, a5), do: JR.scall(WaypointLogHelper, :jm_insertWaypointList, [this, a1, a2, a3, a4, a5])


  def jm_setRandomGeographicMapCellHistoryList(this, p_associatedAdvancedRTSGameLayer, p_pathsList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :pathsList, p_pathsList)
        JR.lset(f, :size, JR.call(JR.lget(f, :pathsList), :jm_size, []))
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :size)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" -> "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.lget(f, :pathsList)])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: setRandomGeographicMapCellHistory"])
    end)
  end


  def jm_moveAwayFromBuilding(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" Trying to move away from building"]), :jm_toString, []), this, "selected: moveAwayFromBuilding"])
    end)
  end


  def jm_needToMove(this, p_associatedAdvancedRTSGameLayer, p_unitWaypointBehavior) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :unitWaypointBehavior, p_unitWaypointBehavior)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [JR.call(JR.lget(f, :unitWaypointBehavior), :jm_getMovementLogicAsString, [])]), :jm_toString, []), this, "needToMove"])
    end)
  end


  def jm_setRandomGeographicMapCellHistory(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" pathsList is null"]), :jm_toString, []), this, "setRandomGeographicMapCellHistory"])
    end)
  end


  def jm_setCurrentPathGeographicMapCellPosition(this, p_associatedAdvancedRTSGameLayer, p_existingCurrentPathGeographicMapCellPosition, p_currentPathGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :existingCurrentPathGeographicMapCellPosition, p_existingCurrentPathGeographicMapCellPosition)
      JR.lset(f, :currentPathGeographicMapCellPosition, p_currentPathGeographicMapCellPosition)
        if (JR.lget(f, :existingCurrentPathGeographicMapCellPosition) == nil) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" currentPathGeographicMapCellPosition: "]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.lget(f, :currentPathGeographicMapCellPosition)])]), :jm_toString, []), this, "setCurrentPathGeographicMapCellPosition"])
        end
    end)
  end


  def jm_setNextUnvisitedPathGeographicMapCellPosition(this, p_associatedAdvancedRTSGameLayer, p_existingNextUnvisitedPathGeographicMapCellPosition, p_nextUnvisitedPathGeographicMapCellPosition) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :existingNextUnvisitedPathGeographicMapCellPosition, p_existingNextUnvisitedPathGeographicMapCellPosition)
      JR.lset(f, :nextUnvisitedPathGeographicMapCellPosition, p_nextUnvisitedPathGeographicMapCellPosition)
        if (JR.lget(f, :existingNextUnvisitedPathGeographicMapCellPosition) != JR.lget(f, :nextUnvisitedPathGeographicMapCellPosition)) do
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" nextUnvisitedPathGeographicMapCellPosition: "]), :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.lget(f, :nextUnvisitedPathGeographicMapCellPosition)])]), :jm_toString, []), this, "setNextUnvisitedPathGeographicMapCellPosition"])
        end
    end)
  end
end


