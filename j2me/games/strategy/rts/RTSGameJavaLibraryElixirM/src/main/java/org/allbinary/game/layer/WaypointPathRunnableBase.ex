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

defmodule WaypointPathRunnableBase do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jinterfaces(), do: [RunnableInterface, PriorityRunnable]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setThread), do: J.Thread
  def jparam_type(:jm_setTargetLayer), do: PathFindingLayerInterface
  def jparam_type(:jm_setUnitLayer), do: PathFindingLayerInterface
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :layerDistanceUtil, nil)
    JR.put(this, :pathFindingLayer, nil)
    JR.put(this, :targetPathFindingLayer, nil)
    JR.put(this, :priorityP, 0)
    JR.put(this, :runningP, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :layerDistanceUtil, LayerDistanceUtil.jm_getInstance())
        JR.put(this, :pathFindingLayer, NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER())
        JR.put(this, :targetPathFindingLayer, NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER())
        JR.put(this, :priorityP, J.Integer.jstatic_MAX_VALUE())
        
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


  def jm_isRunning(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :runningP)})
    end)
  end


  def jm_setRunning(this, p_isRunning) when is_boolean(p_isRunning) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :isRunning, p_isRunning)
        JR.put(this, :runningP, JR.lget(f, :isRunning))
    end)
  end


  def jm_setThread(this, p_thread) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :thread, p_thread)
        nil
    end)
  end


  def jm_setTargetLayer(this, p_waypointLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :waypointLayer, p_waypointLayer)
        JR.put(this, :targetPathFindingLayer, JR.lget(f, :waypointLayer))
        JR.call(this, :jm_setPriority, [])
    end)
  end


  def jm_setPriority(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :pathFindingLayer, JR.get(this, :pathFindingLayer))
        JR.lset(f, :targetLayer, JR.get(this, :targetPathFindingLayer))
        if (JR.lget(f, :targetLayer) != nil) do
            JR.lset(f, :distance, JR.call(JR.get(this, :layerDistanceUtil), :jm_getDistance, [JR.lget(f, :targetLayer), JR.lget(f, :pathFindingLayer)]))
            JR.lset(f, :distanceCategory, div(JR.lget(f, :distance), 70))
            JR.put(this, :priorityP, JR.lget(f, :distanceCategory))
        end
    end)
  end


  def jm_getTargetLayer(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :targetPathFindingLayer)})
    end)
  end


  def jm_setUnitLayer(this, p_unitLayer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :unitLayer, p_unitLayer)
        JR.put(this, :pathFindingLayer, JR.lget(f, :unitLayer))
    end)
  end


  def jm_getPriority(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, JR.get(this, :priorityP)})
    end)
  end


  def jm_isDone(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        throw({:jreturn, true})
    end)
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end
end


