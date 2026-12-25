# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

defmodule WaypointPathRunnable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: WaypointPathRunnableBase
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
    nil
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      WaypointPathRunnableBase.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.call(JR.get(this, :pathFindingLayer), :jm_getWaypointRunnableLogHelper, []), :jm_start, [JR.get(this, :pathFindingLayer)])
            l_waypointBehavior = JR.call(JR.get(this, :pathFindingLayer), :jm_getWaypointBehavior, [])
            l_geographicMapCellPosition = JR.call(JR.get(this, :pathFindingLayer), :jm_getCurrentGeographicMapCellPosition, [])
            if (l_geographicMapCellPosition == nil) do
                throw({:jexception, JR.exception("Exception", "Should never be running here")})
            end
            JR.call(l_waypointBehavior, :jm_setWaypointPathsList, [JR.call(JR.call(JR.call(JR.get(this, :targetPathFindingLayer), :jm_getWaypointBehavior, []), :jm_getWaypoint, []), :jm_getPathsListRunnable, [l_geographicMapCellPosition])])
            JR.call(JR.call(JR.get(this, :pathFindingLayer), :jm_getWaypointRunnableLogHelper, []), :jm_end, [JR.get(this, :pathFindingLayer)])
            J.Thread.jm_sleep(JR.add(15, ((JR.get(this, :priorityP) * 2))))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :RUN), JR.lget(f, :e)])
            JR.call(this, :jm_setRunning, [false])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_isDone(this) do
    _ = this
    true
  end
end


