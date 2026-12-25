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

  def jrc(), do: 1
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
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :basicArrayListUtil, BasicArrayListUtil.jm_getInstance())
        JR.rput(this, :multipassState, MultipassState.jnew())
        JR.put(this, :done, false)
        JR.rput(this, :list, JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, []))
        JR.rput(this, :pathFindingInfo, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
        JR.rput(this, :FIRST_RUNNABLE, FirstRunnable.jnew(this, this))
        JR.rput(this, :SECOND_RUNNABLE, SecondRunnable.jnew(this, this))
        JR.rput(this, :END_RUNNABLE, EndRunnable.jnew(this, this))
        JR.rput(this, :ALREADY_ENDED_RUNNABLE, MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1.jnew())
        JR.rput(this, :currentPassRunnable, JR.get(this, :FIRST_RUNNABLE))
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
      _ = nil
        JR.rput(this, :runningP, p_isRunning)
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
        l_logUtil = LogUtil.jm_getInstance()
        try do
            JR.call(JR.get(this, :currentPassRunnable), :jm_run, [])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(l_logUtil, :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :RUN), JR.lget(f, :e)])
            JR.call(this, :jm_setRunning, [false])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_reset2(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(JR.get(this, :multipassState), :step, 0)
        JR.put(JR.get(this, :multipassState), :iteration, 0)
        JR.put(JR.get(this, :multipassState), :iteration2, 0)
        JR.rput(this, :pathFindingInfo, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
    end)
  end


  def jm_finish(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_reset2(this)
        JR.rput(this, :currentPassRunnable, JR.get(this, :ALREADY_ENDED_RUNNABLE))
        JR.put(this, :done, true)
    end)
  end


  def jm_isDone(this) do
    _ = this
    JR.get(this, :done)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        __MODULE__.jm_reset2(this)
        JR.rput(this, :currentPassRunnable, JR.get(this, :FIRST_RUNNABLE))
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
            __MODULE__.jm_reset2(this)
            l_geographicMapCellPosition = JR.call(JR.get(this, :pathFindingLayer), :jm_getCurrentGeographicMapCellPosition, [])
            if (l_geographicMapCellPosition == nil) do
                throw({:jexception, JR.exception("Exception", "Should never be running here")})
            end
            JR.rput(this, :pathFindingInfo, JR.call(JR.call(JR.call(JR.get(this, :targetPathFindingLayer), :jm_getWaypointBehavior, []), :jm_getWaypoint, []), :jm_getPathFindingInfo, [l_geographicMapCellPosition]))
            l_localPathFindingInfo = JR.get(this, :pathFindingInfo)
            JR.rput(this, :list, JR.call(JR.call(JR.call(JR.get(this, :targetPathFindingLayer), :jm_getWaypointBehavior, []), :jm_getWaypoint, []), :jm_getPathsList, [l_geographicMapCellPosition, l_localPathFindingInfo, JR.get(this, :multipassState)]))
            if (JR.get(this, :list) != JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, [])) do
                JR.call(JR.get(this, :END_RUNNABLE), :jm_run, [])
            else
                JR.rput(this, :currentPassRunnable, JR.get(this, :SECOND_RUNNABLE))
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :RUN), JR.lget(f, :e)])
            JR.call(this, :jm_setRunning, [false])
            __MODULE__.jm_finish(this)
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_processSecondRunnable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_geographicMapCellPosition = JR.call(JR.get(this, :pathFindingLayer), :jm_getCurrentGeographicMapCellPosition, [])
            l_localPathFindingInfo = JR.get(this, :pathFindingInfo)
            JR.rput(this, :list, JR.call(JR.call(JR.call(JR.get(this, :targetPathFindingLayer), :jm_getWaypointBehavior, []), :jm_getWaypoint, []), :jm_getPathsList, [l_geographicMapCellPosition, l_localPathFindingInfo, JR.get(this, :multipassState)]))
            if (JR.get(this, :list) != JR.call(JR.get(this, :basicArrayListUtil), :jm_getImmutableInstance, [])) do
                JR.call(JR.get(this, :END_RUNNABLE), :jm_run, [])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            l_commonStrings = CommonStrings.jm_getInstance()
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(l_commonStrings, :EXCEPTION), this, JR.get(l_commonStrings, :RUN), JR.lget(f, :e)])
            JR.call(this, :jm_setRunning, [false])
            __MODULE__.jm_finish(this)
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_processEndRunnable(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_waypointBehavior = JR.call(JR.get(this, :pathFindingLayer), :jm_getWaypointBehavior, [])
            JR.call(l_waypointBehavior, :jm_setWaypointPathsList, [JR.get(this, :list)])
            JR.call(JR.call(JR.get(this, :pathFindingLayer), :jm_getWaypointRunnableLogHelper, []), :jm_end, [JR.get(this, :pathFindingLayer)])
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
        __MODULE__.jm_finish(this)
    end)
  end
end


