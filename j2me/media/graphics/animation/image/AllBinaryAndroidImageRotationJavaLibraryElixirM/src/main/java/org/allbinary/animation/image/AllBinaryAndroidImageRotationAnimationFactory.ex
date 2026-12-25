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

defmodule AllBinaryAndroidImageRotationAnimationFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseImageAnimationFactory
  def jstatic_method?(:jm_createFactory, 4), do: true
  def jstatic_method?(:jm_createFactoryA, 5), do: true
  def jstatic_method?(:jm_createFactoryU, 2), do: true
  def jstatic_method?(:jm_createFactoryDXYU, 4), do: true
  def jstatic_method?(:jm_createFactoryADXY, 8), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :angleIncrement, 0)
    JR.put(this, :resizeCanvasForRotation, false)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jm_createFactory(p_image, p_width, p_height, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) do
    AllBinaryAndroidImageRotationAnimationFactory.jnew(p_image, p_width, p_height, JR.int16((JR.idiv(JR.int32(JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE)), JR.call(GameConfigurationCentral.jm_getInstance(), :jm_getGameControlFidelity, [])))), p_animationBehaviorFactory, false)
  end

  def jm_createFactory(a1, a2, a3, a4), do: JR.scall(BaseImageAnimationFactory, :jm_createFactory, [a1, a2, a3, a4])


  def jm_createFactoryA(p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory) when is_integer(p_width) and is_integer(p_height) and is_integer(p_angleIncrement) do
    AllBinaryAndroidImageRotationAnimationFactory.jnew(p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory, false)
  end

  def jm_createFactoryA(a1, a2, a3, a4, a5), do: JR.scall(BaseImageAnimationFactory, :jm_createFactoryA, [a1, a2, a3, a4, a5])


  def jm_createFactoryU(p_image, p_animationBehaviorFactory) do
    JR.method(fn ->
      _ = nil
        l_androidImageRotationAnimationFactory = AllBinaryAndroidImageRotationAnimationFactory.jnew(p_image, JR.call(p_image, :jm_getWidth, []), JR.call(p_image, :jm_getHeight, []), JR.int16((JR.idiv(JR.int32(JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE)), JR.call(GameConfigurationCentral.jm_getInstance(), :jm_getGameControlFidelity, [])))), p_animationBehaviorFactory, false)
        JR.call(l_androidImageRotationAnimationFactory, :jm_init, [JR.int32(-(Bitwise.bsr(JR.call(p_image, :jm_getWidth, []), 2))), JR.int32(-(Bitwise.bsr(JR.call(p_image, :jm_getHeight, []), 2)))])
        throw({:jreturn, l_androidImageRotationAnimationFactory})
    end)
  end


  def jm_createFactoryDXYU(p_image, p_dx, p_dy, p_animationBehaviorFactory) when is_integer(p_dx) and is_integer(p_dy) do
    JR.method(fn ->
      _ = nil
        l_androidImageRotationAnimationFactory = AllBinaryAndroidImageRotationAnimationFactory.jnew(p_image, JR.call(p_image, :jm_getWidth, []), JR.call(p_image, :jm_getHeight, []), JR.int16((JR.idiv(JR.int32(JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE)), JR.call(GameConfigurationCentral.jm_getInstance(), :jm_getGameControlFidelity, [])))), p_animationBehaviorFactory, false)
        JR.call(l_androidImageRotationAnimationFactory, :jm_init, [p_dx, p_dy])
        throw({:jreturn, l_androidImageRotationAnimationFactory})
    end)
  end

  def jm_createFactoryDXYU(a1, a2, a3, a4), do: JR.scall(BaseImageAnimationFactory, :jm_createFactoryDXYU, [a1, a2, a3, a4])


  def jm_createFactoryADXY(p_image, p_width, p_height, p_dx, p_dy, p_angleIncrement, p_animationBehaviorFactory, p_resizeCanvasForRotation) when is_integer(p_width) and is_integer(p_height) and is_integer(p_dx) and is_integer(p_dy) and is_integer(p_angleIncrement) and is_boolean(p_resizeCanvasForRotation) do
    JR.method(fn ->
      _ = nil
        l_androidImageRotationAnimationFactory = AllBinaryAndroidImageRotationAnimationFactory.jnew(p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory, p_resizeCanvasForRotation)
        JR.call(l_androidImageRotationAnimationFactory, :jm_init, [p_dx, p_dy])
        throw({:jreturn, l_androidImageRotationAnimationFactory})
    end)
  end

  def jm_createFactoryADXY(a1, a2, a3, a4, a5, a6, a7, a8), do: JR.scall(BaseImageAnimationFactory, :jm_createFactoryADXY, [a1, a2, a3, a4, a5, a6, a7, a8])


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


  def jnew(p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory, p_resizeCanvasForRotation) when is_integer(p_width) and is_integer(p_height) and is_integer(p_angleIncrement) and is_boolean(p_resizeCanvasForRotation) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory, p_resizeCanvasForRotation)
    this
  end

  def jinit(this, p_image, p_width, p_height, p_angleIncrement, p_animationBehaviorFactory, p_resizeCanvasForRotation) when is_integer(p_width) and is_integer(p_height) and is_integer(p_angleIncrement) and is_boolean(p_resizeCanvasForRotation) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BaseImageAnimationFactory.jinit(this, p_image, PrimitiveIntUtil.jm_getArrayInstance(), p_width, p_height, 0, 0, p_animationBehaviorFactory)
        AllBinaryAndroidImageRotationAnimationFactory.jinitfields(this)
        JR.put(this, :angleIncrement, p_angleIncrement)
        JR.put(this, :resizeCanvasForRotation, p_resizeCanvasForRotation)
    end)
  end


  def jm_getCanvasImage(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_features = Features.jm_getInstance()
        if (JR.get(this, :resizeCanvasForRotation) && !JR.call(l_features, :jm_isDefault, [JR.get(OpenGLFeatureFactory.jm_getInstance(), :OPENGL)])) do
            throw({:jreturn, JR.call(ImageCopyUtil.jm_getInstance(), :jm_createImageScale, [JR.call(this, :jm_getImage, []), JR.f32(1.44), false])})
        else
            throw({:jreturn, JR.call(this, :jm_getImage, [])})
        end
    end)
  end


  def jm_getInstance(this, p_instanceId) when is_integer(p_instanceId) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_canvasImage = __MODULE__.jm_getCanvasImage(this)
        l_scaledImage = JR.call(JR.get(this, :animationFactoryImageScaleUtil), :jm_createImage, [l_canvasImage, JR.get(JR.get(this, :animationFactoryInitializationVisitor), :width), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :height), JR.get(JR.get(this, :scaleProperties), :scaleWidth), JR.get(JR.get(this, :scaleProperties), :scaleHeight)])
        l_copyOfScaledImage = JR.call(ImageCopyUtil.jm_getInstance(), :jm_createImage, [l_scaledImage])
        if ((JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dx) != 0) || (JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dy) != 0)) do
            JR.call(JR.get(this, :animationFactoryImageScaleUtil), :jm_processAdjust, [this])
            throw({:jreturn, AllBinaryAdjustedAndroidImageRotationAnimation.jnew(l_scaledImage, l_copyOfScaledImage, AngleInfo.jm_getInstance(JR.get(this, :angleIncrement)), JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dx), JR.get(JR.get(this, :animationFactoryInitializationVisitor), :dy), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
        else
            throw({:jreturn, AllBinaryFlickerAndroidImageRotationAnimation.jnew(l_scaledImage, l_copyOfScaledImage, AngleInfo.jm_getInstance(JR.get(this, :angleIncrement)), JR.get(AngleFactory.jm_getInstance(), :TOTAL_ANGLE), JR.call(JR.get(this, :animationBehaviorFactory), :jm_getOrCreateInstance, []))})
        end
    end)
  end

  def jm_getInstance(this, a1), do: JR.scall(BaseImageAnimationFactory, :jm_getInstance, [this, a1])
end


