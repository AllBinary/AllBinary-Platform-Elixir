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

defmodule RTSLayer2LogHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_steeringUp), do: PathFindingLayerInterface
  def jparam_type(:jm_steeringFireOrStop), do: PathFindingLayerInterface
  def jparam_type(:jm_buildingAbove), do: PathFindingLayerInterface
  def jparam_type(:jm_buildingDown), do: PathFindingLayerInterface
  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -> RTSLayer2LogHelper.jnew() end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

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
    JR.method(fn ->
      f = JR.frame()
      _ = f
        throw({:jreturn, RTSLayer2LogHelper.jstatic_instance()})
    end)
  end


  def jm_steeringUp(this, p_pathFindingLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
        nil
    end)
  end


  def jm_steeringFireOrStop(this, p_pathFindingLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
        nil
    end)
  end


  def jm_buildingAbove(this, p_pathFindingLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
        nil
    end)
  end


  def jm_buildingChaseLeft(this, p_pathFindingLayerInterface, p_angle) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
      JR.lset(f, :angle, p_angle)
        nil
    end)
  end


  def jm_buildingChaseRight(this, p_pathFindingLayerInterface, p_angle) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
      JR.lset(f, :angle, p_angle)
        nil
    end)
  end


  def jm_buildingDown(this, p_pathFindingLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
        nil
    end)
  end


  def jm_buildingChaseDown(this, p_pathFindingLayerInterface, p_angle) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
      JR.lset(f, :angle, p_angle)
        nil
    end)
  end


  def jm_buildingChaseUp(this, p_pathFindingLayerInterface, p_angle) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
      JR.lset(f, :angle, p_angle)
        nil
    end)
  end


  def jm_buildingLeft(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end


  def jm_buildingRight(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        nil
    end)
  end
end


