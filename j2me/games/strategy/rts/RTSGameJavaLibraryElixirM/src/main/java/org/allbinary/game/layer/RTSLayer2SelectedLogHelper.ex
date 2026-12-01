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

defmodule RTSLayer2SelectedLogHelper do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jsuper(), do: RTSLayer2LogHelper
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_steeringUp), do: PathFindingLayerInterface
  def jparam_type(:jm_steeringFireOrStop), do: PathFindingLayerInterface
  def jparam_type(:jm_buildingAbove), do: PathFindingLayerInterface
  def jparam_type(:jm_buildingDown), do: PathFindingLayerInterface
  def jparam_type(:jm_buildingLeft), do: PathFindingLayerInterface
  def jparam_type(:jm_buildingRight), do: PathFindingLayerInterface
  def jparam_type(_), do: nil

def jstatic_instanceC(), do: JR.static_get(__MODULE__, :instanceC, fn -> RTSLayer2SelectedLogHelper.jnew() end)
  def jstatic_set_instanceC(value), do: JR.static_put(__MODULE__, :instanceC, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :TRACK_TO_FIRE_OR_MOVE, nil)
    JR.put(this, :BUILDING_CHASE, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :logUtil, LogUtil.jm_getInstance())
        JR.put(this, :TRACK_TO_FIRE_OR_MOVE, "trackTo:fireOrMove")
        JR.put(this, :BUILDING_CHASE, "buildingChase")
    nil
  end

  def jinit(this) do
    RTSLayer2LogHelper.jinit(this)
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
        throw({:jreturn, RTSLayer2SelectedLogHelper.jstatic_instanceC()})
    end)
  end


  def jm_steeringUp(this, p_pathFindingLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :pathFindingLayerInterface), :jm_getName, [])]), :jm_append, [" steering - Up"]), :jm_toString, []), this, JR.get(this, :TRACK_TO_FIRE_OR_MOVE)])
    end)
  end


  def jm_steeringFireOrStop(this, p_pathFindingLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :pathFindingLayerInterface), :jm_getName, [])]), :jm_append, [" steering - Fire/All Stop"]), :jm_toString, []), this, JR.get(this, :TRACK_TO_FIRE_OR_MOVE)])
    end)
  end


  def jm_buildingAbove(this, p_pathFindingLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :pathFindingLayerInterface), :jm_getName, [])]), :jm_append, [" Building Above"]), :jm_toString, []), this, JR.get(this, :BUILDING_CHASE)])
    end)
  end


  def jm_buildingChaseLeft(this, p_pathFindingLayerInterface, p_angle) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
      JR.lset(f, :angle, p_angle)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :pathFindingLayerInterface), :jm_getName, [])]), :jm_append, [" steering - Going Left: "]), :jm_appendint, [JR.lget(f, :angle)]), :jm_toString, []), this, JR.get(this, :BUILDING_CHASE)])
    end)
  end

  def jm_buildingChaseLeft(this, a1, a2), do: JR.scall(RTSLayer2LogHelper, :jm_buildingChaseLeft, [this, a1, a2])


  def jm_buildingChaseRight(this, p_pathFindingLayerInterface, p_angle) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
      JR.lset(f, :angle, p_angle)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :pathFindingLayerInterface), :jm_getName, [])]), :jm_append, [" steering - Going Right: "]), :jm_appendint, [JR.lget(f, :angle)]), :jm_toString, []), this, JR.get(this, :BUILDING_CHASE)])
    end)
  end

  def jm_buildingChaseRight(this, a1, a2), do: JR.scall(RTSLayer2LogHelper, :jm_buildingChaseRight, [this, a1, a2])


  def jm_buildingDown(this, p_pathFindingLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :pathFindingLayerInterface), :jm_getName, [])]), :jm_append, [" Building Below"]), :jm_toString, []), this, JR.get(this, :BUILDING_CHASE)])
    end)
  end


  def jm_buildingChaseDown(this, p_pathFindingLayerInterface, p_angle) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
      JR.lset(f, :angle, p_angle)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :pathFindingLayerInterface), :jm_getName, [])]), :jm_append, [" steering - Going Down: "]), :jm_appendint, [JR.lget(f, :angle)]), :jm_toString, []), this, JR.get(this, :BUILDING_CHASE)])
    end)
  end

  def jm_buildingChaseDown(this, a1, a2), do: JR.scall(RTSLayer2LogHelper, :jm_buildingChaseDown, [this, a1, a2])


  def jm_buildingChaseUp(this, p_pathFindingLayerInterface, p_angle) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
      JR.lset(f, :angle, p_angle)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :pathFindingLayerInterface), :jm_getName, [])]), :jm_append, [" steering - Going Up: "]), :jm_appendint, [JR.lget(f, :angle)]), :jm_toString, []), this, JR.get(this, :BUILDING_CHASE)])
    end)
  end

  def jm_buildingChaseUp(this, a1, a2), do: JR.scall(RTSLayer2LogHelper, :jm_buildingChaseUp, [this, a1, a2])


  def jm_buildingLeft(this, p_pathFindingLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :pathFindingLayerInterface), :jm_getName, [])]), :jm_append, [" Building Left"]), :jm_toString, []), this, JR.get(this, :BUILDING_CHASE)])
    end)
  end


  def jm_buildingRight(this, p_pathFindingLayerInterface) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
      JR.lset(f, :pathFindingLayerInterface, p_pathFindingLayerInterface)
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.call(JR.lget(f, :pathFindingLayerInterface), :jm_getName, [])]), :jm_append, [" Building Right"]), :jm_toString, []), this, JR.get(this, :BUILDING_CHASE)])
    end)
  end
end


