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
# package org.allbinary.animation

defmodule RotationAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface]
  def jstatic_method?(:jm_createFactory, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstanceAnimation), do: Animation
  def jparam_type(:jm_setInitialScale), do: ScaleProperties
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :totalAngle, 0)
    JR.put(this, :angleIncrement, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jm_createFactory() do
    JR.method(fn ->
      _ = nil
        l_totalAngle = JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE)
        throw({:jreturn, RotationAnimationFactory.jnew(l_totalAngle, JR.int16((JR.idiv(JR.int32(l_totalAngle), JR.call(GameConfigurationCentral.jm_getInstance(), :jm_getGameControlFidelity, [])))))})
    end)
  end


  def jnew(p_totalAngle, p_angleIncrement) when is_integer(p_totalAngle) and is_integer(p_angleIncrement) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_totalAngle, p_angleIncrement)
    this
  end

  def jinit(this, p_totalAngle, p_angleIncrement) when is_integer(p_totalAngle) and is_integer(p_angleIncrement) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :totalAngle, p_totalAngle)
        JR.put(this, :angleIncrement, p_angleIncrement)
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    _ = this
    NullRotationAnimation.jm_createTotalAngle(AngleInfo.jm_getInstance(JR.get(this, :angleIncrement)), JR.get(this, :totalAngle), AnimationBehavior.jm_getInstance())
  end


  def jm_getInstanceAnimation(this, p_animationInterface) do
    _ = this
    NullRotationAnimation.jm_createTotalAngle(AngleInfo.jm_getInstance(JR.get(this, :angleIncrement)), JR.get(this, :totalAngle), AnimationBehavior.jm_getInstance())
  end


  def jm_setInitialScale(this, p_scaleProperties) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


