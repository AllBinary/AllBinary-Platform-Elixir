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
# package org.allbinary.game.layer

defmodule RTSLayerSelectedLogHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: RTSLayerLogHelper
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_doneMoving), do: PathFindingLayerInterface
  def jparam_type(:jm_closeEnough), do: PathFindingLayerInterface
  def jparam_type(:jm_movingLeft), do: PathFindingLayerInterface
  def jparam_type(:jm_movingRight), do: PathFindingLayerInterface
  def jparam_type(:jm_movingUp), do: PathFindingLayerInterface
  def jparam_type(:jm_movingDown), do: PathFindingLayerInterface
  def jparam_type(:jm_currentMoveEnded), do: PathFindingLayerInterface
  def jparam_type(:jm_evade), do: PathFindingLayerInterface
  def jparam_type(:jm_rotateLeft), do: PathFindingLayerInterface
  def jparam_type(:jm_rotateRight), do: PathFindingLayerInterface
  def jparam_type(:jm_noRotation), do: PathFindingLayerInterface
  def jparam_type(_), do: nil

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> RTSLayerSelectedLogHelper.jnew() end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :positionStrings, nil)
    JR.put(this, :TRACKTO_TURNTO, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.put(this, :positionStrings, PositionStrings.jm_getInstance())
        JR.put(this, :TRACKTO_TURNTO, "trackTo:turnTo")
    nil
  end

  def jinit(this) do
    RTSLayerLogHelper.jinit(this)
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
        throw({:jreturn, RTSLayerSelectedLogHelper.jstatic_instanceC()})
    end)
  end


  def jm_setClosestGeographicMapCellHistory(this, p_associatedAdvancedRTSGameLayer, p_pathsList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :pathsList, p_pathsList)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(CommonLabels.jm_getInstance(), :START)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.call(JR.lget(f, :pathsList), :jm_size, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" -> "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.lget(f, :pathsList)])])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: setClosestGeographicMapCellHistory"])
    end)
  end


  def jm_trackTo(this, p_associatedAdvancedRTSGameLayer, p_nextUnvisitedPathGeographicMapCellPosition, p_dx, p_dy, p_reason) when is_integer(p_dx) and is_integer(p_dy) and (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :nextUnvisitedPathGeographicMapCellPosition, p_nextUnvisitedPathGeographicMapCellPosition)
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
      JR.lset(f, :reason, p_reason)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(StringUtil.jm_getInstance(), :jm_toString, [JR.lget(f, :nextUnvisitedPathGeographicMapCellPosition)])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :positionStrings), :DX_LABEL)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :dx)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :positionStrings), :DY_LABEL)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :dy)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.lget(f, :reason)])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, "selected: trackTo"])
    end)
  end

  def jm_trackTo(this, a1, a2, a3, a4, a5), do: JR.scall(RTSLayerLogHelper, :jm_trackTo, [this, a1, a2, a3, a4, a5])


  def jm_turnTo(this, p_associatedAdvancedRTSGameLayer, p_dx, p_dy, p_angleInfo, p_angle, p_movementAngle, p_evading, p_targetAngle) when is_integer(p_dx) and is_integer(p_dy) and is_integer(p_angle) and is_boolean(p_evading) and is_integer(p_targetAngle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :dx, p_dx)
      JR.lset(f, :dy, p_dy)
      JR.lset(f, :angleInfo, p_angleInfo)
      JR.lset(f, :angle, p_angle)
      JR.lset(f, :movementAngle, p_movementAngle)
      JR.lset(f, :evading, p_evading)
      JR.lset(f, :targetAngle, p_targetAngle)
        JR.lset(f, :stringBuffer, StringMaker.jnew())
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" steering - "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :positionStrings), :DX_LABEL)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :dx)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :SPACE)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :positionStrings), :DY_LABEL)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :dy)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" angle: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendint, [JR.lget(f, :angle)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" movementAngle: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.lget(f, :movementAngle), :name)])
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [JR.get(JR.get(this, :commonSeps), :FORWARD_SLASH)])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendshort, [JR.int16(JR.call(JR.lget(f, :movementAngle), :jm_getValue, []))])
        if (JR.lget(f, :angleInfo) != nil) do
            JR.lset(f, :angleIncrement, JR.call(JR.call(JR.lget(f, :angleInfo), :jm_getAngleIncrementInfo, []), :jm_getAngleIncrement, []))
            JR.call(JR.lget(f, :stringBuffer), :jm_append, [" angleIncrement: "])
            JR.call(JR.lget(f, :stringBuffer), :jm_appendshort, [JR.lget(f, :angleIncrement)])
        end
        JR.call(JR.lget(f, :stringBuffer), :jm_append, [" Evading: "])
        JR.call(JR.lget(f, :stringBuffer), :jm_appendboolean, [JR.lget(f, :evading)])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.lget(f, :stringBuffer), :jm_toString, []), this, JR.get(this, :TRACKTO_TURNTO)])
    end)
  end

  def jm_turnTo(this, a1, a2, a3, a4, a5, a6, a7, a8), do: JR.scall(RTSLayerLogHelper, :jm_turnTo, [this, a1, a2, a3, a4, a5, a6, a7, a8])


  def jm_doneMoving(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" steering - done moving 0,0"]), :jm_toString, []), this, JR.get(this, :TRACKTO_TURNTO)])
    end)
  end


  def jm_closeEnough(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" steering - close enough"]), :jm_toString, []), this, JR.get(this, :TRACKTO_TURNTO)])
    end)
  end


  def jm_movingLeft(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" steering - allow movingLeft"]), :jm_toString, []), this, JR.get(this, :TRACKTO_TURNTO)])
    end)
  end


  def jm_movingRight(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" steering - allow movingRight"]), :jm_toString, []), this, JR.get(this, :TRACKTO_TURNTO)])
    end)
  end


  def jm_movingUp(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" steering - allow movingUp"]), :jm_toString, []), this, JR.get(this, :TRACKTO_TURNTO)])
    end)
  end


  def jm_movingDown(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" steering - allow movingDown"]), :jm_toString, []), this, JR.get(this, :TRACKTO_TURNTO)])
    end)
  end


  def jm_currentMoveEnded(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" steering - correct angle, but movement not needed for current deltas so reseting movement angle"]), :jm_toString, []), this, JR.get(this, :TRACKTO_TURNTO)])
    end)
  end


  def jm_evade(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" steering - evade"]), :jm_toString, []), this, JR.get(this, :TRACKTO_TURNTO)])
    end)
  end


  def jm_rotateLeft(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" steering - rotating left"]), :jm_toString, []), this, JR.get(this, :TRACKTO_TURNTO)])
    end)
  end


  def jm_rotateRight(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" steering - rotating right"]), :jm_toString, []), this, JR.get(this, :TRACKTO_TURNTO)])
    end)
  end


  def jm_handle(this, p_associatedAdvancedRTSGameLayer, p_movementAngle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :movementAngle, p_movementAngle)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" steering - movementAngle: "]), :jm_append, [JR.get(JR.lget(f, :movementAngle), :name)]), :jm_append, [JR.get(JR.get(this, :commonSeps), :FORWARD_SLASH)]), :jm_appendshort, [JR.int16(JR.call(JR.lget(f, :movementAngle), :jm_getValue, []))]), :jm_toString, []), this, JR.get(this, :TRACKTO_TURNTO)])
    end)
  end


  def jm_noRotation(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [" steering - Do not rotate"]), :jm_toString, []), this, JR.get(this, :TRACKTO_TURNTO)])
    end)
  end


  def jm_notOnPath(this, p_associatedAdvancedRTSGameLayer, p_geographicMapCellHistory, p_currentGeographicMapCellPosition, p_pathList) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :associatedAdvancedRTSGameLayer, p_associatedAdvancedRTSGameLayer)
      JR.lset(f, :geographicMapCellHistory, p_geographicMapCellHistory)
      JR.lset(f, :currentGeographicMapCellPosition, p_currentGeographicMapCellPosition)
      JR.lset(f, :pathList, p_pathList)
        JR.lset(f, :stringUtil, StringUtil.jm_getInstance())
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :associatedAdvancedRTSGameLayer), :jm_getName, [])]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_appendint, [JR.int32(JR.call(JR.lget(f, :geographicMapCellHistory), :jm_getTotalVisited, []))]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :SPACE)]), :jm_append, [JR.call(JR.lget(f, :stringUtil), :jm_toString, [JR.lget(f, :currentGeographicMapCellPosition)])]), :jm_append, [" - trying to move but not on path: "]), :jm_append, [JR.call(JR.lget(f, :stringUtil), :jm_toString, [JR.lget(f, :pathList)])]), :jm_toString, []), this, "turnTo"])
    end)
  end
end


