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

defmodule AllBinaryHTMLImageRotationAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseImageAnimationFactory
  def jstatic_method?(:jm_createFactoryADXY, 7), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :angleIncrement, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_createFactoryADXY(p_image, p_width, p_height, p_dx, p_dy, p_angleIncrement, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) and is_integer(p_dx) and is_integer(p_dy) and is_integer(p_angleIncrement) do
    JR.method(fn ->
      _ = nil
        l_htmlImageRotationAnimationFactory = AllBinaryHTMLImageRotationAnimationFactory.jnew(p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory)
        JR.call(l_htmlImageRotationAnimationFactory, :jm_init, [p_dx, p_dy])
        throw({:jreturn, l_htmlImageRotationAnimationFactory})
    end)
  end

  def jm_createFactoryADXY(a1, a2, a3, a4, a5, a6, a7), do: JR.scall(BaseImageAnimationFactory, :jm_createFactoryADXY, [a1, a2, a3, a4, a5, a6, a7])


  def jnew(p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) and is_integer(p_angleIncrement) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory)
    this
  end

  def jinit(this, p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) and is_integer(p_angleIncrement) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BaseImageAnimationFactory.jinit(this, p_image, PrimitiveIntUtil.jm_getArrayInstance(), p_width, p_height, 0, 0, p_animationBehaviorFactory)
        AllBinaryHTMLImageRotationAnimationFactory.jinitfields(this)
        JR.put(this, :angleIncrement, p_angleIncrement)
    end)
  end


  def jm_init(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :dx, p_dx)
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :dy, p_dy)
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :originalDx, p_dx)
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :originalDy, p_dy)
    end)
  end

  def jm_init(this, a1, a2), do: JR.scall(BaseImageAnimationFactory, :jm_init, [this, a1, a2])


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_scaledImage = JR.call(JR.get(this, :animationFactoryImageScaleUtil), :jm_createImage, [JR.call(this, :jm_getImage, []), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :width), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :height), JR.get(JR.get(this, :scaleProperties), :scaleWidth), JR.get(JR.get(this, :scaleProperties), :scaleHeight)])
        l_copyOfScaledImage = JR.call(ImageCopyUtil.jm_getInstance(), :jm_createImage, [l_scaledImage])
        if ((JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dx) != 0) || (JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dy) != 0)) do
            JR.call(JR.get(this, :animationFactoryImageScaleUtil), :jm_processAdjust, [this])
            throw({:jreturn, AllBinaryAdjustedHTMLImageRotationAnimation.jnew(l_scaledImage, l_copyOfScaledImage, AngleInfo.jm_getInstance(JR.call(this, :jm_getAngleIncrement, [])), JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dx), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dy), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
        else
            throw({:jreturn, AllBinaryHTMLImageRotationAnimation.jnew(l_scaledImage, l_copyOfScaledImage, AngleInfo.jm_getInstance(JR.get(this, :angleIncrement)), JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
        end
    end)
  end

  def jm_getInstance(this, a1), do: JR.scall(BaseImageAnimationFactory, :jm_getInstance, [this, a1])


  def jm_getAngleIncrement(this) do
    _ = this
    JR.get(this, :angleIncrement)
  end
end


