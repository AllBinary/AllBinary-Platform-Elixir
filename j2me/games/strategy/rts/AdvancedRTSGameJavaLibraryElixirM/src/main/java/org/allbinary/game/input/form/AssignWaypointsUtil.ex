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

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(AssignWaypointsUtil.jnew()) end)
    end)
    nil
  end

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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :WAYPOINT_EVENT, RTSLayerEvent.jnew(NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER()))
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
    JR.class_init(__MODULE__)
    AssignWaypointsUtil.jstatic_instance()
  end


  def jm_set(this, p_unitLayer, p_ownerAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_list = JR.call(JR.call(p_ownerAdvancedRTSGameLayer, :jm_getWaypointBehavior, []), :jm_getOwnedWaypointList, [])
            l_unitWaypointBehavior = JR.call(p_unitLayer, :jm_getWaypointBehavior, [])
            (jloop_n79343 = fn jloop_n79343, l_index ->
              if (l_index >= 0) do
                l_ownedWaypointLayer = JR.call(l_list, :jm_get, [l_index])
                JR.call(JR.get(this, :WAYPOINT_EVENT), :jm_setRtsLayer, [l_ownedWaypointLayer])
                JR.call(l_unitWaypointBehavior, :jm_onWaypointEvent, [JR.get(this, :WAYPOINT_EVENT)])
                jloop_n79343.(jloop_n79343, JR.int32(l_index - 1))
              end
            end
            jloop_n79343.(jloop_n79343, JR.int32(JR.call(l_list, :jm_size, []) - 1)))
            l_waypointLayer = JR.call(PrimaryWaypointHelper.jm_getInstance(), :jm_getWaypointLayer, [])
            if (l_waypointLayer != NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER()) do
                JR.call(JR.get(this, :WAYPOINT_EVENT), :jm_setRtsLayer, [l_waypointLayer])
                JR.call(l_unitWaypointBehavior, :jm_onWaypointEvent, [JR.get(this, :WAYPOINT_EVENT)])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, "set", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end
end


