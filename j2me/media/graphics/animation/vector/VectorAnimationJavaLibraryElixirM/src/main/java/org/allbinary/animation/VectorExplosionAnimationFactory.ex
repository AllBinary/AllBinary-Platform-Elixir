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

defmodule VectorExplosionAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [ProceduralAnimationInterfaceFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getInstanceAnimation), do: Animation
  def jparam_type(:jm_setBasicColorP), do: BasicColor
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :vectorExplosionGenerator, nil)
    JR.put(this, :basicColor, nil)
    JR.put(this, :animationBehaviorFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :vectorExplosionGenerator, VectorExplosionGenerator.jm_getInstance())
        JR.rput(this, :basicColor, JR.get(BasicColorFactory.jm_getInstance(), :WHITE))
        
    nil
  end


  def jnew(p_basicColor, p_animationBehaviorFactory) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_basicColor, p_animationBehaviorFactory)
    this
  end

  def jinit(this, p_basicColor, p_animationBehaviorFactory) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :animationBehaviorFactory, p_animationBehaviorFactory)
        __MODULE__.jm_setBasicColorP(this, p_basicColor)
    end)
  end


  def jm_getInstanceAnimation(this, p_animationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vectorRotationAnimationInterface = p_animationInterface
        l_frame = JR.call(l_vectorRotationAnimationInterface, :jm_getFrame, [])
        l_framePoints = JR.call(l_vectorRotationAnimationInterface, :jm_getPoints, [l_frame])
        l_points = JR.call(JR.get(this, :vectorExplosionGenerator), :jm_getInstance, [l_framePoints, 6, JR.get(JR.get(this, :vectorExplosionGenerator), :ROTATION)])
        throw({:jreturn, VectorRotationAnimation.jnew(l_points, __MODULE__.jm_getBasicColorP(this), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
    end)
  end


  def jm_setBasicColorP(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :basicColor, p_basicColor)
    end)
  end


  def jm_getBasicColorP(this) do
    _ = this
    JR.get(this, :basicColor)
  end
end


