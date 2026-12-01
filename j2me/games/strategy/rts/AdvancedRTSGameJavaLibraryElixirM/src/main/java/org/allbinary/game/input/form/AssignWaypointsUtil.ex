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
# package org.allbinary.game.input.form

defmodule AssignWaypointsUtil do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> AssignWaypointsUtil.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :WAYPOINT_EVENT, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :WAYPOINT_EVENT, RTSLayerEvent.jnew(NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER()))
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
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
        throw({:jreturn, AssignWaypointsUtil.jstatic_instance()})
    end)
  end


  def jm_set(this, p_unitLayer, p_ownerAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :unitLayer, p_unitLayer)
      JR.lset(f, :ownerAdvancedRTSGameLayer, p_ownerAdvancedRTSGameLayer)
        try do
            JR.lset(f, :list, JR.call(JR.call(JR.lget(f, :ownerAdvancedRTSGameLayer), :jm_getWaypointBehavior, []), :jm_getOwnedWaypointList, []))
            JR.lset(f, :unitWaypointBehavior, JR.call(JR.lget(f, :unitLayer), :jm_getWaypointBehavior, []))
            JR.lset(f, :index, JR.int32(JR.call(JR.lget(f, :list), :jm_size, []) - 1))
            JR.jfor(fn -> (JR.lget(f, :index) >= 0) end, fn -> JR.lpostinc(f, :index, -1) end, fn ->
                JR.lset(f, :ownedWaypointLayer, JR.call(JR.lget(f, :list), :jm_get, [JR.lget(f, :index)]))
                JR.call(JR.get(this, :WAYPOINT_EVENT), :jm_setRtsLayer, [JR.lget(f, :ownedWaypointLayer)])
                JR.call(JR.lget(f, :unitWaypointBehavior), :jm_onWaypointEvent, [JR.get(this, :WAYPOINT_EVENT)])
            end)
            JR.lset(f, :waypointLayer, JR.call(PrimaryWaypointHelper.jm_getInstance(), :jm_getWaypointLayer, []))
            if (JR.lget(f, :waypointLayer) != NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER()) do
                JR.call(JR.get(this, :WAYPOINT_EVENT), :jm_setRtsLayer, [JR.lget(f, :waypointLayer)])
                JR.call(JR.lget(f, :unitWaypointBehavior), :jm_onWaypointEvent, [JR.get(this, :WAYPOINT_EVENT)])
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, "set", JR.lget(f, :e)])
        end
    end)
  end
end


