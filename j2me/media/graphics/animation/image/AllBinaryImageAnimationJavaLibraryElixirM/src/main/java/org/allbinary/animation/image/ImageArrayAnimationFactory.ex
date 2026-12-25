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
# package org.allbinary.animation.image

defmodule ImageArrayAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AnimationInterfaceFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setInitialScale), do: ScaleProperties
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :dx, 0)
    JR.put(this, :dy, 0)
    JR.put(this, :imageArray, nil)
    JR.put(this, :animationBehaviorFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.put(this, :dx, 0)
        JR.put(this, :dy, 0)
        
        
    nil
  end


  def jnew(p_imageArray, p_dx, p_dy, p_animationBehaviorFactory) when is_integer(p_dx) and is_integer(p_dy) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_imageArray, p_dx, p_dy, p_animationBehaviorFactory)
    this
  end

  def jinit(this, p_imageArray, p_dx, p_dy, p_animationBehaviorFactory) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :imageArray, p_imageArray)
        JR.rput(this, :animationBehaviorFactory, p_animationBehaviorFactory)
        JR.put(this, :dx, p_dx)
        JR.put(this, :dy, p_dy)
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(this, :dx) != 0) || (JR.get(this, :dy) != 0)) do
            throw({:jreturn, AdjustedImageArrayAnimation.jnew(JR.get(this, :imageArray), JR.get(this, :dx), JR.get(this, :dy), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
        else
            throw({:jreturn, ImageArrayAnimation.jnew(JR.get(this, :imageArray), AnimationBehavior.jm_getInstance())})
        end
    end)
  end


  def jm_setInitialScale(this, p_scaleProperties) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


