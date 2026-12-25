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

defmodule AllBinaryFlickerAndroidImageRotationAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AnimationInterfaceFactoryInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setImage), do: MidpImage
  def jparam_type(:jm_setInitialScale), do: ScaleProperties
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :image, nil)
    JR.put(this, :angleIncrement, 0)
    JR.put(this, :animationBehaviorFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :image, NullImage.jstatic_NULL_IMAGE())
        
        
    nil
  end


  def jnew(p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) and is_integer(p_angleIncrement) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory)
    this
  end

  def jinit(this, p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) and is_integer(p_angleIncrement) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.call(this, :jm_setImage, [p_image])
        JR.put(this, :angleIncrement, p_angleIncrement)
        JR.rput(this, :animationBehaviorFactory, p_animationBehaviorFactory)
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_image = JR.call(ImageCopyUtil.jm_getInstance(), :jm_createImage, [JR.call(this, :jm_getImage, [])])
        throw({:jreturn, AllBinaryFlickerAndroidImageRotationAnimation.jnew(JR.call(this, :jm_getImage, []), l_image, AngleInfo.jm_getInstance(JR.get(this, :angleIncrement)), JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
    end)
  end


  def jm_getAngleIncrement(this) do
    _ = this
    JR.get(this, :angleIncrement)
  end


  def jm_setImage(this, p_image) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :image, p_image)
    end)
  end


  def jm_getImage(this) do
    _ = this
    JR.get(this, :image)
  end


  def jm_setInitialScale(this, p_scaleProperties) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


