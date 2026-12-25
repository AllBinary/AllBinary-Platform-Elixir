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

  def jrc(), do: 1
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
        JR.rput(this, :layerDistanceUtil, LayerDistanceUtil.jm_getInstance())
        JR.rput(this, :pathFindingLayer, NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER())
        JR.rput(this, :targetPathFindingLayer, NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER())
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
    _ = this
    JR.get(this, :runningP)
  end


  def jm_setRunning(this, p_isRunning) when is_boolean(p_isRunning) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :runningP, p_isRunning)
    end)
  end


  def jm_setThread(this, p_thread) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_setTargetLayer(this, p_waypointLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :targetPathFindingLayer, p_waypointLayer)
        JR.call(this, :jm_setPriority, [])
    end)
  end


  def jm_setPriority(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_pathFindingLayer = JR.get(this, :pathFindingLayer)
        l_targetLayer = JR.get(this, :targetPathFindingLayer)
        if (l_targetLayer != nil) do
            l_distance = JR.call(JR.get(this, :layerDistanceUtil), :jm_getDistance, [l_targetLayer, l_pathFindingLayer])
            l_distanceCategory = div(l_distance, 70)
            JR.put(this, :priorityP, l_distanceCategory)
        end
    end)
  end


  def jm_getTargetLayer(this) do
    _ = this
    JR.get(this, :targetPathFindingLayer)
  end


  def jm_setUnitLayer(this, p_unitLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :pathFindingLayer, p_unitLayer)
    end)
  end


  def jm_getPriority(this) do
    _ = this
    JR.get(this, :priorityP)
  end


  def jm_isDone(this) do
    _ = this
    true
  end


  def jm_run(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


