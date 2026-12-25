#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

defmodule Driver do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setTurnSpeed), do: J.Integer
  def jparam_type(:jm_setTrackPathSelectionSkill), do: J.Integer
  def jparam_type(:jm_setAggression), do: Aggression
  def jparam_type(_), do: nil

def jstatic_NULL_DRIVER(), do: JR.static_get(__MODULE__, :NULL_DRIVER, fn -> nil end)
  def jstatic_set_NULL_DRIVER(value), do: JR.static_put(__MODULE__, :NULL_DRIVER, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NULL_DRIVER, fn -> jstatic_set_NULL_DRIVER(Driver.jnew(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [0]), JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [0]), Aggression.jnew(JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [0]), JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [0]), JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [0])))) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :turnSpeed, nil)
    JR.put(this, :trackPathSelectionSkill, nil)
    JR.put(this, :aggression, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :turnSpeed, JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [0]))
        JR.rput(this, :trackPathSelectionSkill, JR.call(SmallIntegerSingletonFactory.jm_getInstance(), :jm_getAt, [0]))
        
    nil
  end


  def jnew(p_turnSpeed, p_trackPathSelectionSkill, p_aggression) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_turnSpeed, p_trackPathSelectionSkill, p_aggression)
    this
  end

  def jinit(this, p_turnSpeed, p_trackPathSelectionSkill, p_aggression) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setTurnSpeed, [p_turnSpeed])
        JR.call(this, :jm_setTrackPathSelectionSkill, [p_trackPathSelectionSkill])
        JR.rput(this, :aggression, p_aggression)
    end)
  end


  def jm_getTurnSpeed(this) do
    _ = this
    JR.get(this, :turnSpeed)
  end


  def jm_setTurnSpeed(this, p_turnSpeed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :turnSpeed, p_turnSpeed)
    end)
  end


  def jm_getTrackPathSelectionSkill(this) do
    _ = this
    JR.get(this, :trackPathSelectionSkill)
  end


  def jm_setTrackPathSelectionSkill(this, p_trackPathSelectionSkill) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :trackPathSelectionSkill, p_trackPathSelectionSkill)
    end)
  end


  def jm_getAggression(this) do
    _ = this
    JR.get(this, :aggression)
  end


  def jm_setAggression(this, p_aggression) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :aggression, p_aggression)
    end)
  end
end


