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

defmodule AllBinaryArrayImageRotationAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseImageAnimationFactory
  def jstatic_method?(:jm_createFactory, 3), do: true
  def jstatic_method?(:jm_createFactoryA, 4), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :imageArray, nil)
    JR.put(this, :angleIncrement, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :imageArray, NullImage.jstatic_NULL_IMAGE_ARRAY())
        
    nil
  end


  def jm_createFactory(p_image, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = nil
        l_arrayImageRotationAnimationFactory = AllBinaryArrayImageRotationAnimationFactory.jnew(p_image, JR.call(p_image, :jm_getWidth, []), JR.call(p_image, :jm_getHeight, []), JR.idiv(JR.int32(JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE)), JR.call(GameConfigurationCentral.jm_getInstance(), :jm_getGameControlFidelity, [])), AnimationBehaviorFactory.jm_getInstance())
        JR.call(l_arrayImageRotationAnimationFactory, :jm_initDXY, [p_dx, p_dy])
        throw({:jreturn, l_arrayImageRotationAnimationFactory})
    end)
  end

  def jm_createFactory(a1, a2, a3), do: JR.scall(BaseImageAnimationFactory, :jm_createFactory, [a1, a2, a3])


  def jm_createFactoryA(p_image, p_dx, p_dy, p_angleIncrement) when is_integer(p_dx) and is_integer(p_dy) and is_integer(p_angleIncrement) do
    JR.method(fn ->
      _ = nil
        l_arrayImageRotationAnimationFactory = AllBinaryArrayImageRotationAnimationFactory.jnew(p_image, JR.call(p_image, :jm_getWidth, []), JR.call(p_image, :jm_getHeight, []), p_angleIncrement, AnimationBehaviorFactory.jm_getInstance())
        JR.call(l_arrayImageRotationAnimationFactory, :jm_initDXY, [p_dx, p_dy])
        throw({:jreturn, l_arrayImageRotationAnimationFactory})
    end)
  end

  def jm_createFactoryA(a1, a2, a3, a4), do: JR.scall(BaseImageAnimationFactory, :jm_createFactoryA, [a1, a2, a3, a4])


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
        AllBinaryArrayImageRotationAnimationFactory.jinitfields(this)
        JR.put(this, :angleIncrement, p_angleIncrement)
        __MODULE__.jm_init(this)
    end)
  end


  def jm_init(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setImageArray, [JR.call(ImageToRotationImageArrayUtil.jm_getInstance(), :jm_generate, [JR.call(this, :jm_getImage, []), JR.call(this, :jm_getAngleIncrement, []), JR.int32(JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE))])])
    end)
  end


  def jm_initDXY(this, p_dx, p_dy) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :dx, p_dx)
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :dy, p_dy)
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :originalDx, p_dx)
        JR.put(JR.get(this, :animationFactoryInitializationVisitor), :originalDy, p_dy)
    end)
  end

  def jm_initDXY(this, a1, a2), do: JR.scall(BaseImageAnimationFactory, :jm_initDXY, [this, a1, a2])


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_scaledImageArray = JR.anew(JR.alength(JR.get(this, :imageArray)), nil)
        l_size = JR.alength(l_scaledImageArray)
        l_image = JR.call(this, :jm_getImage, [])
        (jloop_n71211 = fn jloop_n71211, l_index ->
          if (l_index < l_size) do
            JR.aset(l_scaledImageArray, l_index, JR.call(JR.get(this, :animationFactoryImageScaleUtil), :jm_createImage, [l_image, JR.call(l_image, :jm_getWidth, []), JR.call(l_image, :jm_getHeight, []), JR.get(JR.get(this, :scaleProperties), :scaleWidth), JR.get(JR.get(this, :scaleProperties), :scaleHeight)]))
            jloop_n71211.(jloop_n71211, JR.int32(l_index + 1))
          end
        end
        jloop_n71211.(jloop_n71211, 0))
        if ((JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dx) != 0) || (JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dy) != 0)) do
            JR.call(JR.get(this, :animationFactoryImageScaleUtil), :jm_processAdjust, [this])
            throw({:jreturn, AdjustedImageArrayRotationAnimation.jnew(l_scaledImageArray, AngleInfo.jm_getInstance(JR.int16(JR.call(this, :jm_getAngleIncrement, []))), JR.int32(JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE)), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dx), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dy), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
        else
            throw({:jreturn, ImageArrayRotationAnimation.jnew(l_scaledImageArray, AngleInfo.jm_getInstance(JR.int16(JR.call(this, :jm_getAngleIncrement, []))), JR.int32(JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE)), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
        end
    end)
  end

  def jm_getInstance(this, a1), do: JR.scall(BaseImageAnimationFactory, :jm_getInstance, [this, a1])


  def jm_setImageArray(this, p_imageArray) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :imageArray, p_imageArray)
    end)
  end


  def jm_getAngleIncrement(this) do
    _ = this
    JR.get(this, :angleIncrement)
  end
end


