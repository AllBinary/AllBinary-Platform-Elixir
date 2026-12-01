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

defmodule MultipassWaypointPathRunnable do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: WaypointPathRunnableBase
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :basicArrayListUtil, nil)
    JR.put(this, :multipassState, nil)
    JR.put(this, :done, false)
    JR.put(this, :list, nil)
    JR.put(this, :pathFindingInfo, nil)
    JR.put(this, :FIRST_RUNNABLE, nil)
    JR.put(this, :SECOND_RUNNABLE, nil)
    JR.put(this, :END_RUNNABLE, nil)
    JR.put(this, :ALREADY_ENDED_RUNNABLE, nil)
    JR.put(this, :currentPassRunnable, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :basicArrayListUtil, BasicArrayListUtil.jm_getInstance())
        JR.put(this, :multipassState, MultipassState.jnew())
        JR.put(this, :done, false)
        JR.put(this, :list, JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, []))
        JR.put(this, :pathFindingInfo, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
        JR.put(this, :FIRST_RUNNABLE, FirstRunnable.jnew(this))
        JR.put(this, :SECOND_RUNNABLE, SecondRunnable.jnew(this))
        JR.put(this, :END_RUNNABLE, EndRunnable.jnew(this))
        JR.put(this, :ALREADY_ENDED_RUNNABLE, ARunnable.jnew())
        JR.put(this, :currentPassRunnable, JR.get(this, :FIRST_RUNNABLE))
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


  def jm_setRunning(this, p_isRunning) when is_boolean(p_isRunning) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :isRunning, p_isRunning)
        JR.put(this, :runningP, JR.lget(f, :isRunning))
        if JR.get(this, :runningP) do
            JR.call(this, :jm_reset, [])
            JR.put(this, :done, false)
        end
    end)
  end

  def jm_setRunning(this, a1), do: JR.scall(WaypointPathRunnableBase, :jm_setRunning, [this, a1])


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :logUtil, LogUtil.jm_getInstance())
        try do
            JR.call(JR.get(this, :currentPassRunnable), :jm_run, [])
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.lget(f, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, JR.get(JR.lget(f, :commonStrings), :RUN), JR.lget(f, :e)])
            JR.call(this, :jm_setRunning, [false])
        end
    end)
  end


  def jm_reset2(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(JR.get(this, :multipassState), :step, 0)
        JR.put(JR.get(this, :multipassState), :iteration, 0)
        JR.put(JR.get(this, :multipassState), :iteration2, 0)
        JR.put(this, :pathFindingInfo, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
    end)
  end


  def jm_finish(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(this, :jm_reset2, [])
        JR.put(this, :currentPassRunnable, JR.get(this, :ALREADY_ENDED_RUNNABLE))
        JR.put(this, :done, true)
    end)
  end


  def jm_isDone(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :done)})
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(this, :jm_reset2, [])
        JR.put(this, :currentPassRunnable, JR.get(this, :FIRST_RUNNABLE))
        JR.put(this, :done, false)
    end)
  end


  def jm_processFirstRunnable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.call(JR.call(JR.get(this, :pathFindingLayer), :jm_getWaypointRunnableLogHelper, []), :jm_start, [JR.get(this, :pathFindingLayer)])
            JR.call(this, :jm_reset2, [])
            JR.lset(f, :geographicMapCellPosition, JR.call(JR.get(this, :pathFindingLayer), :jm_getCurrentGeographicMapCellPosition, []))
            if (JR.lget(f, :geographicMapCellPosition) == nil) do
                throw({:jexception, JR.exception("Exception", "Should never be running here")})
            end
            JR.put(this, :pathFindingInfo, JR.call(JR.call(JR.call(JR.get(this, :targetPathFindingLayer), :jm_getWaypointBehavior, []), :jm_getWaypoint, []), :jm_getPathFindingInfo, [JR.lget(f, :geographicMapCellPosition)]))
            JR.lset(f, :localPathFindingInfo, JR.get(this, :pathFindingInfo))
            JR.put(this, :list, JR.call(JR.call(JR.call(JR.get(this, :targetPathFindingLayer), :jm_getWaypointBehavior, []), :jm_getWaypoint, []), :jm_getPathsList, [JR.lget(f, :geographicMapCellPosition), JR.lget(f, :localPathFindingInfo), JR.get(this, :multipassState)]))
            if (JR.get(this, :list) != JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, [])) do
                JR.call(JR.get(this, :END_RUNNABLE), :jm_run, [])
            else
                JR.put(this, :currentPassRunnable, JR.get(this, :SECOND_RUNNABLE))
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, JR.get(JR.lget(f, :commonStrings), :RUN), JR.lget(f, :e)])
            JR.call(this, :jm_setRunning, [false])
            JR.call(this, :jm_finish, [])
        end
    end)
  end


  def jm_processSecondRunnable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :geographicMapCellPosition, JR.call(JR.get(this, :pathFindingLayer), :jm_getCurrentGeographicMapCellPosition, []))
            JR.lset(f, :localPathFindingInfo, JR.get(this, :pathFindingInfo))
            JR.put(this, :list, JR.call(JR.call(JR.call(JR.get(this, :targetPathFindingLayer), :jm_getWaypointBehavior, []), :jm_getWaypoint, []), :jm_getPathsList, [JR.lget(f, :geographicMapCellPosition), JR.lget(f, :localPathFindingInfo), JR.get(this, :multipassState)]))
            if (JR.get(this, :list) != JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, [])) do
                JR.call(JR.get(this, :END_RUNNABLE), :jm_run, [])
            end
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, JR.get(JR.lget(f, :commonStrings), :RUN), JR.lget(f, :e)])
            JR.call(this, :jm_setRunning, [false])
            JR.call(this, :jm_finish, [])
        end
    end)
  end


  def jm_processEndRunnable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            JR.lset(f, :waypointBehavior, JR.call(JR.get(this, :pathFindingLayer), :jm_getWaypointBehavior, []))
            JR.call(JR.lget(f, :waypointBehavior), :jm_setWaypointPathsList, [JR.get(this, :list)])
            JR.call(JR.call(JR.get(this, :pathFindingLayer), :jm_getWaypointRunnableLogHelper, []), :jm_end, [JR.get(this, :pathFindingLayer)])
        catch
            {:jexception, jexception} ->
                JR.lset(f, :e, jexception)
            JR.lset(f, :commonStrings, CommonStrings.jm_getInstance())
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.lget(f, :commonStrings), :EXCEPTION), this, JR.get(JR.lget(f, :commonStrings), :RUN), JR.lget(f, :e)])
            JR.call(this, :jm_setRunning, [false])
        end
        JR.call(this, :jm_finish, [])
    end)
  end
end


