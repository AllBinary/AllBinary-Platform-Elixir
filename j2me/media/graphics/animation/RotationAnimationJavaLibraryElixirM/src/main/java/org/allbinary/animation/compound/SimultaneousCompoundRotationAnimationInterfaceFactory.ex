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
# package org.allbinary.animation.compound

defmodule SimultaneousCompoundRotationAnimationInterfaceFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CompoundAnimationInterfaceFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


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


  def jnew(p_basicAnimationInterfaceFactoryInterfaceArray, p_animationBehaviorFactory) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_basicAnimationInterfaceFactoryInterfaceArray, p_animationBehaviorFactory)
    this
  end

  def jinit(this, p_basicAnimationInterfaceFactoryInterfaceArray, p_animationBehaviorFactory) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        CompoundAnimationInterfaceFactory.jinit(this, p_basicAnimationInterfaceFactoryInterfaceArray, p_animationBehaviorFactory)
        SimultaneousCompoundRotationAnimationInterfaceFactory.jinitfields(this)
        if (p_animationBehaviorFactory == AnimationBehaviorFactory.jm_getInstance()) do
            ForcedLogUtil.jm_log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)
        end
    end)
  end


  def jm_createArray(this, p_size) when is_integer(p_size) do
    _ = this
    JR.anew(p_size, nil)
  end

  def jm_createArray(this, a1), do: JR.scall(CompoundAnimationInterfaceFactory, :jm_createArray, [this, a1])


  def jm_createAnimation(this, p_animationInterfaceArray) do
    _ = this
    SimultaneousCompoundRotationAnimation.jnew(p_animationInterfaceArray, JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))
  end
end


