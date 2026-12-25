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
# package org.allbinary.animation.image

defmodule LazyImageRotationAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AnimationInterfaceFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setInitialScale), do: ScaleProperties
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :layoutIndex, 0)
    JR.put(this, :animationInterfaceFactoryInterface, nil)
    JR.put(this, :scaleProperties, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        JR.rput(this, :scaleProperties, ScaleProperties.jstatic_instance())
    nil
  end


  def jnew(p_layoutIndex, p_associatedLazyAnimationId, p_animationInterfaceFactoryInterface) when is_integer(p_layoutIndex) and is_integer(p_associatedLazyAnimationId) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layoutIndex, p_associatedLazyAnimationId, p_animationInterfaceFactoryInterface)
    this
  end

  def jinit(this, p_layoutIndex, p_associatedLazyAnimationId, p_animationInterfaceFactoryInterface) when is_integer(p_layoutIndex) and is_integer(p_associatedLazyAnimationId) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :layoutIndex, p_layoutIndex)
        JR.rput(this, :animationInterfaceFactoryInterface, p_animationInterfaceFactoryInterface)
        JR.put(ImageCacheFactory.jm_getInstance(), :hasAnyLazyAnimationFactories, true)
        if (JR.get(JR.get(this, :animationInterfaceFactoryInterface), :animationBehaviorFactory) == AnimationBehaviorFactory.jm_getInstance()) do
            ForcedLogUtil.jm_log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)
        end
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.call(JR.call(JR.get(this, :animationInterfaceFactoryInterface), :jm_getImage, []), :jm_isReady, []) do
            JR.call(JR.get(this, :animationInterfaceFactoryInterface), :jm_setInitialScale, [JR.get(this, :scaleProperties)])
            throw({:jreturn, JR.call(JR.get(this, :animationInterfaceFactoryInterface), :jm_getInstance, [p_instanceId])})
        else
            throw({:jreturn, LazyImageRotationAnimation.jnew(JR.get(this, :layoutIndex), p_instanceId, JR.get(this, :scaleProperties), JR.get(this, :animationInterfaceFactoryInterface), JR.call(JR.get(JR.get(this, :animationInterfaceFactoryInterface), :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
        end
    end)
  end


  def jm_setInitialScale(this, p_scaleProperties) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :scaleProperties, p_scaleProperties)
    end)
  end
end


