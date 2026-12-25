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

defmodule RTSLayerLogHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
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

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -> jstatic_set_instance(RTSLayerLogHelper.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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
    RTSLayerLogHelper.jstatic_instance()
  end


  def jm_setClosestGeographicMapCellHistory(this, p_associatedAdvancedRTSGameLayer, p_pathsList) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_trackTo(this, p_associatedAdvancedRTSGameLayer, p_nextUnvisitedPathGeographicMapCellPosition, p_dx, p_dy, p_reason) when is_integer(p_dx) and is_integer(p_dy) and (is_binary(p_reason) or is_nil(p_reason)) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_turnTo(this, p_associatedAdvancedRTSGameLayer, p_dx, p_dy, p_angleInfo, p_angle, p_movementAngle, p_evading, p_targetAngle) when is_integer(p_dx) and is_integer(p_dy) and is_integer(p_angle) and is_boolean(p_evading) and is_integer(p_targetAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_doneMoving(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_closeEnough(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_movingLeft(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_movingRight(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_movingUp(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_movingDown(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_currentMoveEnded(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_evade(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_rotateLeft(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_rotateRight(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_handle(this, p_associatedAdvancedRTSGameLayer, p_movementAngle) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_noRotation(this, p_associatedAdvancedRTSGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_notOnPath(this, p_associatedAdvancedRTSGameLayer, p_geographicMapCellHistory, p_currentGeographicMapCellPosition, p_pathList) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


