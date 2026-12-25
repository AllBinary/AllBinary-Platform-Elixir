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

#TWB - Adjustments should be done in the resource creation and not at the animation level
defmodule PooledImageArrayRotationAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [AnimationInterfaceFactoryInterface]
  def jstatic_method?(:jm_createFactory, 2), do: true
  def jstatic_method?(:jm_createDXY, 4), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_setInitialScale), do: ScaleProperties
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :allBinaryImageRotationAnimationInfo, nil)
    JR.put(this, :animationBehaviorFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :allBinaryImageRotationAnimationInfo, JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT))
        
    nil
  end


  def jm_createFactory(p_image, p_animationBehaviorFactory) do
    JR.method(fn ->
      _ = nil
        l_totalAngle = JR.int32(JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE))
        l_angleIncrement = (JR.idiv(l_totalAngle, JR.call(GameConfigurationCentral.jm_getInstance(), :jm_getGameControlFidelity, [])))
        throw({:jreturn, PooledImageArrayRotationAnimationFactory.jnew(p_image, JR.call(p_image, :jm_getWidth, []), JR.call(p_image, :jm_getHeight, []), JR.int32(-(Bitwise.bsr(JR.call(p_image, :jm_getWidth, []), 2))), JR.int32(-(Bitwise.bsr(JR.call(p_image, :jm_getHeight, []), 2))), l_angleIncrement, p_animationBehaviorFactory)})
    end)
  end


  def jm_createDXY(p_image, p_dx, p_dy, p_animationBehaviorFactory) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = nil
        l_totalAngle = JR.int32(JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE))
        l_angleIncrement = (JR.idiv(l_totalAngle, JR.call(GameConfigurationCentral.jm_getInstance(), :jm_getGameControlFidelity, [])))
        throw({:jreturn, PooledImageArrayRotationAnimationFactory.jnew(p_image, JR.call(p_image, :jm_getWidth, []), JR.call(p_image, :jm_getHeight, []), p_dx, p_dy, l_angleIncrement, p_animationBehaviorFactory)})
    end)
  end


  def jnew(p_image, p_width, p_height, p_dx, p_dy, p_angleIncrement, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) and is_integer(p_dx) and is_integer(p_dy) and is_integer(p_angleIncrement) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image, p_width, p_height, p_dx, p_dy, p_angleIncrement, p_animationBehaviorFactory)
    this
  end

  def jinit(this, p_image, p_width, p_height, p_dx, p_dy, p_angleIncrement, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) and is_integer(p_dx) and is_integer(p_dy) and is_integer(p_angleIncrement) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :animationBehaviorFactory, p_animationBehaviorFactory)
        l_totalAngle = JR.int32(JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE))
        l_imageArray = JR.call(ImageToRotationImageArrayUtil.jm_getInstance(), :jm_generate, [p_image, p_angleIncrement, l_totalAngle])
        JR.rput(this, :allBinaryImageRotationAnimationInfo, ImageArrayRotationAnimationInfo.jnew(l_imageArray, p_angleIncrement, l_totalAngle, p_dx, p_dy))
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    _ = this
    AdjustedImageArrayRotationAnimation.jm_createAdjustedImageArrayRotationAnimationInfo(JR.get(this, :allBinaryImageRotationAnimationInfo), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))
  end


  def jm_setInitialScale(this, p_scaleProperties) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end
end


